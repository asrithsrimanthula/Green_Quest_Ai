import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart' hide UserProfile;
import 'package:serverpod_auth_idp_server/providers/email.dart';

import '../../generated/protocol.dart';
import '../services/profile_service.dart';

/// Direct account registration & password sign-in backed by Serverpod's
/// built-in `AuthUsers`, `EmailIdp` password hashing, and JWT `TokenManager`.
///
/// Allows users to create their own account immediately in local development
/// without requiring an external Gmail/SMTP server, while staying 100%
/// compatible with Serverpod's native auth sessions and email OTP flows.
class GqAuthEndpoint extends Endpoint {
  static final RegExp _emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  /// Registers a new user account, hashes the password with Serverpod's
  /// `EmailIdp` pepper/hasher, creates the GreenQuest profile & streak, and
  /// returns a real Serverpod JWT [AuthSuccess] session.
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

    if (cleanName.length < 2 || cleanName.length > 60) {
      throw GreenQuestException(
        code: 'invalid_name',
        message: 'Full name must be between 2 and 60 characters.',
      );
    }
    if (!_emailRegex.hasMatch(cleanEmail)) {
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

    // Check if an account already exists for this email.
    final existingProfiles = await AuthServices.instance.userProfiles.admin
        .listUserProfiles(session, email: cleanEmail, limit: 1);
    if (existingProfiles.isNotEmpty) {
      throw GreenQuestException(
        code: 'email_exists',
        message:
            'An account with this email already exists. Please sign in instead.',
      );
    }

    final authUser = await AuthServices.instance.authUsers.create(session);

    try {
      await AuthServices.instance.emailIdp.admin.createEmailAuthentication(
        session,
        authUserId: authUser.id,
        email: cleanEmail,
        password: password,
      );

      await AuthServices.instance.userProfiles.createUserProfile(
        session,
        authUser.id,
        UserProfileData(
          email: cleanEmail,
          fullName: cleanName,
        ),
      );
    } catch (e) {
      // Avoid leaving behind an orphaned auth user if email creation fails.
      try {
        await AuthServices.instance.authUsers.delete(
          session,
          authUserId: authUser.id,
        );
      } catch (_) {}
      if (e is GreenQuestException) rethrow;
      throw GreenQuestException(
        code: 'registration_failed',
        message:
            'Could not create your account. The email may already be registered.',
      );
    }

    // Create the GreenQuest profile and apply optional college/community.
    final profile = await ProfileService.ensureProfile(session, authUser.id);
    final safeCollege = _trimOpt(college, 120);
    final safeCommunity = _trimOpt(community, 120);
    await UserProfile.db.updateRow(
      session,
      profile.copyWith(
        displayName: cleanName,
        college: safeCollege ?? profile.college,
        community: safeCommunity ?? profile.community,
        updatedAt: DateTime.now().toUtc(),
      ),
    );

    return AuthServices.instance.tokenManager.issueToken(
      session,
      authUserId: authUser.id,
      method: 'email',
    );
  }

  /// Authenticates an existing user using Serverpod's secure `EmailIdp.login`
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
        _ =>
          'Invalid email or password. Please check your credentials or create an account.',
      };
      throw GreenQuestException(
        code: 'invalid_credentials',
        message: message,
      );
    } on GreenQuestException {
      rethrow;
    } catch (_) {
      throw GreenQuestException(
        code: 'login_failed',
        message: 'Sign in failed. Please check your email and password.',
      );
    }
  }

  static String? _trimOpt(String? v, int maxLen) {
    if (v == null) return null;
    final t = v.trim();
    if (t.isEmpty) return null;
    return t.length <= maxLen ? t : t.substring(0, maxLen);
  }
}
