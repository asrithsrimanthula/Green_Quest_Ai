import 'dart:math';

import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart' hide UserProfile;
import 'package:serverpod_auth_idp_server/providers/email.dart';

import '../../generated/protocol.dart';
import '../services/email_service.dart';
import '../services/password_hash_service.dart';
import '../services/profile_service.dart';

/// GreenQuest authentication endpoint supporting:
/// 1. Gmail 6-digit verification code registration (`sendRegistrationCode` -> `completeRegistration`)
/// 2. Passwordless Gmail 6-digit OTP sign-in (`sendLoginCode` -> `loginWithCode`)
/// 3. Gmail 6-digit password reset (`sendPasswordResetCode` -> `completePasswordReset`)
/// 4. Welcome confirmation email sent to user's Gmail upon account creation
/// 5. Pure-Dart PBKDF2-HMAC-SHA256 password hashing (zero native DLL dependencies)
/// 6. Seamless compatibility with Serverpod `AuthUser`, `EmailAccount`, and `ServerSideSessions`
class GqAuthEndpoint extends Endpoint {
  static final RegExp _emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
  static final Random _rng = Random.secure();

  static const String _purposeRegister = 'reg';
  static const String _purposeLogin = 'login';
  static const String _purposeReset = 'reset';

  /// Tells the frontend whether Gmail SMTP credentials are configured on the server.
  Future<bool> isGmailConfigured(Session session) async {
    return EmailService.isConfigured(session);
  }

  /// Step 1 of verified signup: validates input, confirms the email is not
  /// already registered, generates a 6-digit code, stores its hash in PostgreSQL,
  /// and sends the verification email to the user's Gmail.
  Future<Map<String, bool>> sendRegistrationCode(
    Session session, {
    required String fullName,
    required String email,
    required String password,
  }) async {
    final cleanName = fullName.trim();
    final cleanEmail = email.trim().toLowerCase();

    _validateBasics(
      fullName: cleanName,
      email: cleanEmail,
      password: password,
    );
    await _ensureEmailAvailable(session, cleanEmail);

    if (!EmailService.isConfigured(session)) {
      return {
        'emailSent': false,
        'smtpConfigured': false,
      };
    }

    final code = await _storeVerificationCode(
      session,
      purpose: _purposeRegister,
      email: cleanEmail,
    );

    final delivery = await EmailService.sendVerificationCode(
      session,
      toEmail: cleanEmail,
      fullName: cleanName,
      code: code,
    );

    if (!delivery.sent) {
      throw GreenQuestException(
        code: 'email_send_failed',
        message:
            delivery.error ??
            'Could not send the verification code to $cleanEmail. Please check your Gmail SMTP settings.',
      );
    }

    return {
      'emailSent': true,
      'smtpConfigured': true,
    };
  }

  /// Step 2 of verified signup: checks the 6-digit Gmail verification code,
  /// creates the account & profile, sends a Welcome confirmation email to Gmail,
  /// and returns a live Serverpod [AuthSuccess] session.
  Future<AuthSuccess> completeRegistration(
    Session session, {
    required String fullName,
    required String email,
    required String password,
    required String verificationCode,
    String? college,
    String? community,
  }) async {
    final cleanName = fullName.trim();
    final cleanEmail = email.trim().toLowerCase();
    final cleanCode = verificationCode.trim();

    _validateBasics(
      fullName: cleanName,
      email: cleanEmail,
      password: password,
    );
    await _consumeVerificationCode(
      session,
      purpose: _purposeRegister,
      email: cleanEmail,
      code: cleanCode,
    );

    return _createAccountAndIssueToken(
      session,
      fullName: cleanName,
      email: cleanEmail,
      password: password,
      college: college,
      community: community,
    );
  }

  /// Step 1 of passwordless Gmail OTP sign-in: sends a 6-digit code to an
  /// existing account's email address.
  Future<Map<String, bool>> sendLoginCode(
    Session session, {
    required String email,
  }) async {
    final cleanEmail = email.trim().toLowerCase();
    if (!_emailRegex.hasMatch(cleanEmail)) {
      throw GreenQuestException(
        code: 'invalid_email',
        message: 'Please enter a valid email address.',
      );
    }

    if (!EmailService.isConfigured(session)) {
      return {
        'emailSent': false,
        'smtpConfigured': false,
      };
    }

    final emailAccount = await EmailAccount.db.findFirstRow(
      session,
      where: (t) => t.email.equals(cleanEmail),
    );
    if (emailAccount == null) {
      throw GreenQuestException(
        code: 'invalid_credentials',
        message:
            'No account found for $cleanEmail. Please check your email or create an account.',
      );
    }

    final profile = await ProfileService.ensureProfile(
      session,
      emailAccount.authUserId,
    );
    final code = await _storeVerificationCode(
      session,
      purpose: _purposeLogin,
      email: cleanEmail,
    );

    final delivery = await EmailService.sendLoginOtpCode(
      session,
      toEmail: cleanEmail,
      fullName: profile.displayName,
      code: code,
    );
    if (!delivery.sent) {
      throw GreenQuestException(
        code: 'email_send_failed',
        message:
            delivery.error ??
            'Could not send the sign-in code to $cleanEmail. Please check your Gmail SMTP settings.',
      );
    }

    return {
      'emailSent': true,
      'smtpConfigured': true,
    };
  }

  /// Step 2 of passwordless Gmail OTP sign-in: verifies the 6-digit code and
  /// returns a live Serverpod [AuthSuccess] session.
  Future<AuthSuccess> loginWithCode(
    Session session, {
    required String email,
    required String verificationCode,
  }) async {
    final cleanEmail = email.trim().toLowerCase();
    final cleanCode = verificationCode.trim();
    if (!_emailRegex.hasMatch(cleanEmail)) {
      throw GreenQuestException(
        code: 'invalid_email',
        message: 'Please enter a valid email address.',
      );
    }

    final emailAccount = await EmailAccount.db.findFirstRow(
      session,
      where: (t) => t.email.equals(cleanEmail),
    );
    if (emailAccount == null) {
      throw GreenQuestException(
        code: 'invalid_credentials',
        message:
            'No account found for $cleanEmail. Please check your email or create an account.',
      );
    }

    await _consumeVerificationCode(
      session,
      purpose: _purposeLogin,
      email: cleanEmail,
      code: cleanCode,
    );

    await ProfileService.ensureProfile(session, emailAccount.authUserId);
    return AuthServices.instance.tokenManager.issueToken(
      session,
      authUserId: emailAccount.authUserId,
      method: 'email',
    );
  }

  /// Step 1 of Gmail password reset: sends a 6-digit code to an existing account.
  Future<Map<String, bool>> sendPasswordResetCode(
    Session session, {
    required String email,
  }) async {
    final cleanEmail = email.trim().toLowerCase();
    if (!_emailRegex.hasMatch(cleanEmail)) {
      throw GreenQuestException(
        code: 'invalid_email',
        message: 'Please enter a valid email address.',
      );
    }

    if (!EmailService.isConfigured(session)) {
      return {
        'emailSent': false,
        'smtpConfigured': false,
      };
    }

    final emailAccount = await EmailAccount.db.findFirstRow(
      session,
      where: (t) => t.email.equals(cleanEmail),
    );
    if (emailAccount == null) {
      throw GreenQuestException(
        code: 'invalid_credentials',
        message:
            'No account found for $cleanEmail. Please check your email or create an account.',
      );
    }

    final code = await _storeVerificationCode(
      session,
      purpose: _purposeReset,
      email: cleanEmail,
    );

    final delivery = await EmailService.sendPasswordResetCode(
      session,
      toEmail: cleanEmail,
      code: code,
    );
    if (!delivery.sent) {
      throw GreenQuestException(
        code: 'email_send_failed',
        message:
            delivery.error ??
            'Could not send the reset code to $cleanEmail. Please check your Gmail SMTP settings.',
      );
    }

    return {
      'emailSent': true,
      'smtpConfigured': true,
    };
  }

  /// Step 2 of Gmail password reset: verifies the 6-digit code, updates the
  /// account password using pure-Dart PBKDF2-HMAC-SHA256, and signs the user in.
  Future<AuthSuccess> completePasswordReset(
    Session session, {
    required String email,
    required String verificationCode,
    required String newPassword,
  }) async {
    final cleanEmail = email.trim().toLowerCase();
    final cleanCode = verificationCode.trim();
    if (!_emailRegex.hasMatch(cleanEmail)) {
      throw GreenQuestException(
        code: 'invalid_email',
        message: 'Please enter a valid email address.',
      );
    }
    if (newPassword.length < 6) {
      throw GreenQuestException(
        code: 'weak_password',
        message: 'Password must be at least 6 characters long.',
      );
    }

    final emailAccount = await EmailAccount.db.findFirstRow(
      session,
      where: (t) => t.email.equals(cleanEmail),
    );
    if (emailAccount == null) {
      throw GreenQuestException(
        code: 'invalid_credentials',
        message:
            'No account found for $cleanEmail. Please check your email or create an account.',
      );
    }

    await _consumeVerificationCode(
      session,
      purpose: _purposeReset,
      email: cleanEmail,
      code: cleanCode,
    );

    final newHash = PasswordHashService.hashPassword(
      password: newPassword,
      pepper: _pepper(session),
    );
    await EmailAccount.db.updateRow(
      session,
      emailAccount.copyWith(passwordHash: newHash),
    );

    await ProfileService.ensureProfile(session, emailAccount.authUserId);
    return AuthServices.instance.tokenManager.issueToken(
      session,
      authUserId: emailAccount.authUserId,
      method: 'email',
    );
  }

  /// Direct account creation fallback (used when Gmail SMTP is not yet configured
  /// in local development). Still checks email uniqueness, hashes with PBKDF2,
  /// creates the GreenQuest profile, and sends a welcome email if SMTP is set.
  Future<AuthSuccess> register(
    Session session, {
    required String fullName,
    required String email,
    required String password,
    String? college,
    String? community,
  }) async {
    final cleanName = fullName.trim();
    final cleanEmail = email.trim().toLowerCase();

    _validateBasics(
      fullName: cleanName,
      email: cleanEmail,
      password: password,
    );

    if (EmailService.isConfigured(session)) {
      throw GreenQuestException(
        code: 'verification_required',
        message:
            'Please verify your Gmail with the 6-digit verification code first.',
      );
    }

    return _createAccountAndIssueToken(
      session,
      fullName: cleanName,
      email: cleanEmail,
      password: password,
      college: college,
      community: community,
    );
  }

  /// Authenticates an existing user using pure-Dart PBKDF2 verification (or
  /// Serverpod's Argon2 `EmailIdp.login` when native Argon2 is available)
  /// and returns a real Serverpod JWT [AuthSuccess] session.
  Future<AuthSuccess> login(
    Session session, {
    required String email,
    required String password,
  }) async {
    final cleanEmail = email.trim().toLowerCase();
    if (!_emailRegex.hasMatch(cleanEmail) || password.isEmpty) {
      throw GreenQuestException(
        code: 'invalid_credentials',
        message: 'Please enter both your email address and password.',
      );
    }

    final emailAccount = await EmailAccount.db.findFirstRow(
      session,
      where: (t) => t.email.equals(cleanEmail),
    );
    if (emailAccount == null) {
      throw GreenQuestException(
        code: 'invalid_credentials',
        message:
            'No account found for $cleanEmail. Please check your email or create an account.',
      );
    }

    if (emailAccount.passwordHash.startsWith(PasswordHashService.prefix)) {
      final valid = PasswordHashService.verifyPassword(
        password: password,
        pepper: _pepper(session),
        storedHash: emailAccount.passwordHash,
      );
      if (!valid) {
        throw GreenQuestException(
          code: 'invalid_credentials',
          message: 'Incorrect password. Please try again.',
        );
      }
      await ProfileService.ensureProfile(session, emailAccount.authUserId);
      return AuthServices.instance.tokenManager.issueToken(
        session,
        authUserId: emailAccount.authUserId,
        method: 'email',
      );
    }

    try {
      final authSuccess = await AuthServices.instance.emailIdp.login(
        session,
        email: cleanEmail,
        password: password,
      );
      await ProfileService.ensureProfile(session, authSuccess.authUserId);
      return authSuccess;
    } on EmailAccountLoginException catch (e) {
      final message = switch (e.reason) {
        EmailAccountLoginExceptionReason.tooManyAttempts =>
          'Too many failed login attempts. Please wait a moment and try again.',
        _ => 'Incorrect email or password.',
      };
      throw GreenQuestException(code: 'invalid_credentials', message: message);
    } catch (e) {
      session.log('Login failed for $cleanEmail: $e', level: LogLevel.warning);
      throw GreenQuestException(
        code: 'login_failed',
        message: 'Sign in failed. Please check your email and password.',
      );
    }
  }

  Future<AuthSuccess> _createAccountAndIssueToken(
    Session session, {
    required String fullName,
    required String email,
    required String password,
    String? college,
    String? community,
  }) async {
    await _ensureEmailAvailable(session, email);

    final passwordHash = PasswordHashService.hashPassword(
      password: password,
      pepper: _pepper(session),
    );

    final authUser = await AuthServices.instance.authUsers.create(session);

    try {
      await EmailAccount.db.insertRow(
        session,
        EmailAccount(
          authUserId: authUser.id,
          email: email,
          passwordHash: passwordHash,
        ),
      );

      await AuthServices.instance.userProfiles.createUserProfile(
        session,
        authUser.id,
        UserProfileData(
          email: email,
          fullName: fullName,
        ),
      );
    } catch (e, stack) {
      session.log(
        'Account creation failed for $email: $e',
        level: LogLevel.error,
        exception: e,
        stackTrace: stack,
      );
      try {
        await AuthServices.instance.authUsers.delete(
          session,
          authUserId: authUser.id,
        );
      } catch (_) {}
      throw GreenQuestException(
        code: 'registration_failed',
        message: 'Could not create your account: $e',
      );
    }

    final profile = await ProfileService.ensureProfile(session, authUser.id);
    final safeCollege = _trimOpt(college, 120);
    final safeCommunity = _trimOpt(community, 120);
    final updatedProfile = await UserProfile.db.updateRow(
      session,
      profile.copyWith(
        displayName: fullName,
        college: safeCollege ?? profile.college,
        community: safeCommunity ?? profile.community,
        updatedAt: DateTime.now().toUtc(),
      ),
    );

    // Send a welcome confirmation email to the user's Gmail if SMTP is configured.
    if (EmailService.isConfigured(session)) {
      await EmailService.sendWelcomeEmail(
        session,
        toEmail: email,
        fullName: fullName,
        username: updatedProfile.username,
      );
    }

    return AuthServices.instance.tokenManager.issueToken(
      session,
      authUserId: authUser.id,
      method: 'email',
    );
  }

  Future<void> _ensureEmailAvailable(Session session, String email) async {
    final existingAccount = await EmailAccount.db.findFirstRow(
      session,
      where: (t) => t.email.equals(email),
    );
    if (existingAccount != null) {
      throw GreenQuestException(
        code: 'email_exists',
        message:
            'An account with $email already exists. Please sign in instead.',
      );
    }

    final existingProfiles = await AuthServices.instance.userProfiles.admin
        .listUserProfiles(session, email: email, limit: 1);
    if (existingProfiles.isNotEmpty) {
      throw GreenQuestException(
        code: 'email_exists',
        message:
            'An account with $email already exists. Please sign in instead.',
      );
    }
  }

  Future<String> _storeVerificationCode(
    Session session, {
    required String purpose,
    required String email,
  }) async {
    await _ensureVerificationTable(session);
    final key = '$purpose:$email';
    final code = (100000 + _rng.nextInt(900000)).toString();
    final codeHash = PasswordHashService.hashVerificationCode(
      email: key,
      code: code,
      pepper: _pepper(session),
    );
    final now = DateTime.now().toUtc();
    final expiresAt = now.add(const Duration(minutes: 15));

    await session.db.unsafeExecute(
      '''
      INSERT INTO gq_email_verification (email, code_hash, expires_at, attempts, created_at)
      VALUES (@key, @codeHash, @expiresAt, 0, @createdAt)
      ON CONFLICT (email) DO UPDATE SET
        code_hash = EXCLUDED.code_hash,
        expires_at = EXCLUDED.expires_at,
        attempts = 0,
        created_at = EXCLUDED.created_at
      ''',
      parameters: QueryParameters.named({
        'key': key,
        'codeHash': codeHash,
        'expiresAt': expiresAt,
        'createdAt': now,
      }),
    );

    return code;
  }

  Future<void> _consumeVerificationCode(
    Session session, {
    required String purpose,
    required String email,
    required String code,
  }) async {
    if (code.length != 6 || int.tryParse(code) == null) {
      throw GreenQuestException(
        code: 'invalid_code',
        message:
            'Please enter the 6-digit verification code sent to your Gmail.',
      );
    }

    await _ensureVerificationTable(session);
    final key = '$purpose:$email';

    final rows = await session.db.unsafeQuery(
      '''
      SELECT code_hash, expires_at, attempts
      FROM gq_email_verification
      WHERE email = @key
      LIMIT 1
      ''',
      parameters: QueryParameters.named({'key': key}),
    );

    if (rows.isEmpty) {
      throw GreenQuestException(
        code: 'code_not_found',
        message:
            'No active verification code found. Please request a new code.',
      );
    }

    final row = rows.first.toColumnMap();
    final storedHash = row['code_hash'] as String;
    final expiresAt = (row['expires_at'] as DateTime).toUtc();
    final attempts = row['attempts'] as int;

    if (DateTime.now().toUtc().isAfter(expiresAt)) {
      await session.db.unsafeExecute(
        'DELETE FROM gq_email_verification WHERE email = @key',
        parameters: QueryParameters.named({'key': key}),
      );
      throw GreenQuestException(
        code: 'code_expired',
        message:
            'This verification code has expired. Please request a new one.',
      );
    }

    if (attempts >= 5) {
      throw GreenQuestException(
        code: 'too_many_attempts',
        message: 'Too many incorrect code attempts. Please request a new code.',
      );
    }

    final matches = PasswordHashService.verifyCode(
      email: key,
      code: code,
      pepper: _pepper(session),
      storedHash: storedHash,
    );
    if (!matches) {
      await session.db.unsafeExecute(
        'UPDATE gq_email_verification SET attempts = attempts + 1 WHERE email = @key',
        parameters: QueryParameters.named({'key': key}),
      );
      throw GreenQuestException(
        code: 'invalid_code',
        message:
            'Incorrect verification code. Please check your Gmail and try again.',
      );
    }

    await session.db.unsafeExecute(
      'DELETE FROM gq_email_verification WHERE email = @key',
      parameters: QueryParameters.named({'key': key}),
    );
  }

  Future<void> _ensureVerificationTable(Session session) async {
    await session.db.unsafeExecute('''
      CREATE TABLE IF NOT EXISTS gq_email_verification (
        email TEXT PRIMARY KEY,
        code_hash TEXT NOT NULL,
        expires_at TIMESTAMPTZ NOT NULL,
        attempts INTEGER NOT NULL DEFAULT 0,
        created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
      )
    ''');
  }

  void _validateBasics({
    required String fullName,
    required String email,
    required String password,
  }) {
    if (fullName.length < 2 || fullName.length > 60) {
      throw GreenQuestException(
        code: 'invalid_name',
        message: 'Full name must be between 2 and 60 characters.',
      );
    }
    if (!_emailRegex.hasMatch(email)) {
      throw GreenQuestException(
        code: 'invalid_email',
        message: 'Please enter a valid email address.',
      );
    }
    if (password.length < 6) {
      throw GreenQuestException(
        code: 'weak_password',
        message: 'Password must be at least 6 characters long.',
      );
    }
  }

  String _pepper(Session session) =>
      session.passwords['emailSecretHashPepper'] ?? 'greenquest-default-pepper';

  static String? _trimOpt(String? v, int maxLen) {
    if (v == null) return null;
    final t = v.trim();
    if (t.isEmpty) return null;
    return t.length <= maxLen ? t : t.substring(0, maxLen);
  }
}
