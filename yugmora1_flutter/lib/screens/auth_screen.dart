// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:yugmora1_client/yugmora1_client.dart';

import '../client.dart';
import '../theme/gq_theme.dart';
import '../widgets/gq_glass.dart';
import '../widgets/gq_motion.dart';
import '../widgets/gq_widgets.dart';

enum _AuthFlow {
  passwordLogin,
  otpLogin,
  passwordReset,
  register,
}

/// GreenQuest AI authentication screen supporting:
/// - Email & Password Sign In
/// - Passwordless 6-digit Gmail Verification Code Sign In
/// - Forgot Password reset via 6-digit Gmail Verification Code
/// - Create Account with 6-digit Gmail Verification Code & Welcome email
///   (falls back smoothly to direct creation when Gmail SMTP is not yet set
///   in `yugmora1_server/config/passwords.yaml`)
class AuthScreen extends StatefulWidget {
  final VoidCallback onAuthenticated;
  final VoidCallback onBackToLanding;
  final bool startInRegisterMode;

  const AuthScreen({
    super.key,
    required this.onAuthenticated,
    required this.onBackToLanding,
    this.startInRegisterMode = false,
  });

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  static final RegExp _emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  late _AuthFlow _flow;
  bool _awaitingCode = false;
  bool? _gmailConfigured;
  bool _obscurePassword = true;
  bool _obscureConfirm = true;
  bool _busy = false;
  String? _error;
  String? _info;

  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();
  final _collegeCtrl = TextEditingController();
  final _communityCtrl = TextEditingController();
  final _codeCtrl = TextEditingController();

  bool get _isRegisterTab => _flow == _AuthFlow.register;

  @override
  void initState() {
    super.initState();
    _flow = widget.startInRegisterMode
        ? _AuthFlow.register
        : _AuthFlow.passwordLogin;
    _checkGmailStatus();
  }

  Future<void> _checkGmailStatus() async {
    try {
      final ok = await client.gqAuth.isGmailConfigured();
      if (mounted) setState(() => _gmailConfigured = ok);
    } catch (_) {
      if (mounted) setState(() => _gmailConfigured = false);
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    _confirmCtrl.dispose();
    _collegeCtrl.dispose();
    _communityCtrl.dispose();
    _codeCtrl.dispose();
    super.dispose();
  }

  void _switchFlow(_AuthFlow next, {String? info}) {
    setState(() {
      _flow = next;
      _awaitingCode = false;
      _error = null;
      _info = info;
      _codeCtrl.clear();
      if (next == _AuthFlow.passwordReset) {
        _passwordCtrl.clear();
        _confirmCtrl.clear();
      }
    });
  }

  String _formatError(Object e) {
    if (e is GreenQuestException) return e.message;
    final text = e.toString();
    if (text.contains('GreenQuestException')) {
      final match = RegExp(r'message:\s*([^,\)]+)').firstMatch(text);
      if (match != null) return match.group(1)!.trim();
    }
    if (text.contains('DeserializationTypeNotFoundException') ||
        text.contains('FormatException')) {
      return 'Server response mismatch. Please refresh the page and restart the server.';
    }
    if (text.contains('Failed to fetch') ||
        text.contains('ClientException') ||
        text.contains('SocketException')) {
      return 'Unable to reach the GreenQuest AI server. Make sure the server is running on localhost:8085.';
    }
    return text.replaceFirst('Exception: ', '');
  }

  String _gmailNotConfiguredMessage(String feature) =>
      'To use $feature, add your sender Gmail address and 16-character Google App Password to yugmora1_server/config/passwords.yaml (gmailSenderEmail & gmailAppPassword), then restart the server.';

  bool _validateEmailOnly() {
    final email = _emailCtrl.text.trim();
    if (!_emailRegex.hasMatch(email)) {
      setState(() => _error = 'Please enter a valid email address.');
      return false;
    }
    return true;
  }

  bool _validateRegisterInputs() {
    final name = _nameCtrl.text.trim();
    final email = _emailCtrl.text.trim();
    final password = _passwordCtrl.text;

    if (name.length < 2 || name.length > 60) {
      setState(
        () => _error = 'Full name must be between 2 and 60 characters.',
      );
      return false;
    }
    if (!_emailRegex.hasMatch(email)) {
      setState(() => _error = 'Please enter a valid email address.');
      return false;
    }
    if (password.length < 6) {
      setState(
        () => _error = 'Password must be at least 6 characters long.',
      );
      return false;
    }
    if (password != _confirmCtrl.text) {
      setState(() => _error = 'Passwords do not match.');
      return false;
    }
    return true;
  }

  bool _validateSixDigitCode() {
    final code = _codeCtrl.text.trim();
    if (code.length != 6 || int.tryParse(code) == null) {
      setState(
        () => _error =
            'Please enter the 6-digit numeric verification code from your Gmail.',
      );
      return false;
    }
    return true;
  }

  Future<void> _submitPasswordLogin() async {
    if (_busy) return;
    setState(() {
      _error = null;
      _info = null;
    });
    if (!_validateEmailOnly()) return;
    if (_passwordCtrl.text.isEmpty) {
      setState(() => _error = 'Please enter your password.');
      return;
    }

    setState(() => _busy = true);
    try {
      final authSuccess = await client.gqAuth.login(
        email: _emailCtrl.text.trim(),
        password: _passwordCtrl.text,
      );
      await client.auth.updateSignedInUser(authSuccess);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Signed in to GreenQuest AI!'),
          backgroundColor: GqColors.emerald,
        ),
      );
      widget.onAuthenticated();
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = _formatError(e));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _sendLoginCode() async {
    if (_busy) return;
    setState(() {
      _error = null;
      _info = null;
    });
    if (!_validateEmailOnly()) return;

    setState(() => _busy = true);
    try {
      final result = await client.gqAuth.sendLoginCode(
        email: _emailCtrl.text.trim(),
      );
      if (!mounted) return;
      if (result['emailSent'] == true) {
        setState(() {
          _gmailConfigured = true;
          _awaitingCode = true;
          _info =
              'Sign-in verification code sent to ${_emailCtrl.text.trim()}! Check your Gmail inbox (and Spam folder).';
        });
      } else {
        setState(() {
          _gmailConfigured = false;
          _error = _gmailNotConfiguredMessage('Gmail code sign-in');
        });
      }
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = _formatError(e));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _verifyLoginCode() async {
    if (_busy) return;
    setState(() {
      _error = null;
      _info = null;
    });
    if (!_validateEmailOnly() || !_validateSixDigitCode()) return;

    setState(() => _busy = true);
    try {
      final authSuccess = await client.gqAuth.loginWithCode(
        email: _emailCtrl.text.trim(),
        verificationCode: _codeCtrl.text.trim(),
      );
      await client.auth.updateSignedInUser(authSuccess);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Gmail verified! Signed in to GreenQuest AI.'),
          backgroundColor: GqColors.emerald,
        ),
      );
      widget.onAuthenticated();
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = _formatError(e));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _sendResetCode() async {
    if (_busy) return;
    setState(() {
      _error = null;
      _info = null;
    });
    if (!_validateEmailOnly()) return;

    setState(() => _busy = true);
    try {
      final result = await client.gqAuth.sendPasswordResetCode(
        email: _emailCtrl.text.trim(),
      );
      if (!mounted) return;
      if (result['emailSent'] == true) {
        setState(() {
          _gmailConfigured = true;
          _awaitingCode = true;
          _info =
              'Password reset code sent to ${_emailCtrl.text.trim()}! Enter it below with your new password.';
        });
      } else {
        setState(() {
          _gmailConfigured = false;
          _error = _gmailNotConfiguredMessage('Gmail password reset');
        });
      }
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = _formatError(e));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _completePasswordReset() async {
    if (_busy) return;
    setState(() {
      _error = null;
      _info = null;
    });
    if (!_validateEmailOnly() || !_validateSixDigitCode()) return;
    if (_passwordCtrl.text.length < 6) {
      setState(
        () => _error = 'New password must be at least 6 characters long.',
      );
      return;
    }
    if (_passwordCtrl.text != _confirmCtrl.text) {
      setState(() => _error = 'Passwords do not match.');
      return;
    }

    setState(() => _busy = true);
    try {
      final authSuccess = await client.gqAuth.completePasswordReset(
        email: _emailCtrl.text.trim(),
        verificationCode: _codeCtrl.text.trim(),
        newPassword: _passwordCtrl.text,
      );
      await client.auth.updateSignedInUser(authSuccess);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Password updated & signed in!'),
          backgroundColor: GqColors.emerald,
        ),
      );
      widget.onAuthenticated();
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = _formatError(e));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _sendVerificationOrCreate() async {
    if (_busy) return;
    setState(() {
      _error = null;
      _info = null;
    });
    if (!_validateRegisterInputs()) return;

    setState(() => _busy = true);
    try {
      // When we already know SMTP isn't configured, register directly to avoid
      // an extra round-trip while keeping local development unblocked.
      if (_gmailConfigured == false) {
        await _createAccountDirectly();
        return;
      }

      final init = await client.gqAuth.sendRegistrationCode(
        fullName: _nameCtrl.text.trim(),
        email: _emailCtrl.text.trim(),
        password: _passwordCtrl.text,
      );

      if (!mounted) return;
      if (init['emailSent'] == true) {
        setState(() {
          _gmailConfigured = true;
          _awaitingCode = true;
          _info =
              'Verification code sent to ${_emailCtrl.text.trim()}! Please check your Gmail inbox (and Spam folder).';
        });
      } else {
        setState(() => _gmailConfigured = false);
        await _createAccountDirectly();
      }
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = _formatError(e));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _createAccountDirectly() async {
    final authSuccess = await client.gqAuth.register(
      fullName: _nameCtrl.text.trim(),
      email: _emailCtrl.text.trim(),
      password: _passwordCtrl.text,
      college: _collegeCtrl.text.trim().isEmpty
          ? null
          : _collegeCtrl.text.trim(),
      community: _communityCtrl.text.trim().isEmpty
          ? null
          : _communityCtrl.text.trim(),
    );
    await client.auth.updateSignedInUser(authSuccess);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Account created! Welcome to GreenQuest AI.'),
        backgroundColor: GqColors.emerald,
      ),
    );
    widget.onAuthenticated();
  }

  Future<void> _verifyCodeAndFinishRegistration() async {
    if (_busy) return;
    setState(() {
      _error = null;
      _info = null;
    });
    if (!_validateRegisterInputs() || !_validateSixDigitCode()) return;

    setState(() => _busy = true);
    try {
      final authSuccess = await client.gqAuth.completeRegistration(
        fullName: _nameCtrl.text.trim(),
        email: _emailCtrl.text.trim(),
        password: _passwordCtrl.text,
        verificationCode: _codeCtrl.text.trim(),
        college: _collegeCtrl.text.trim().isEmpty
            ? null
            : _collegeCtrl.text.trim(),
        community: _communityCtrl.text.trim().isEmpty
            ? null
            : _communityCtrl.text.trim(),
      );
      await client.auth.updateSignedInUser(authSuccess);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Account verified & created! Welcome email sent to ${_emailCtrl.text.trim()}.',
          ),
          backgroundColor: GqColors.emerald,
        ),
      );
      widget.onAuthenticated();
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = _formatError(e));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  String _heading() {
    return switch (_flow) {
      _AuthFlow.register =>
        _awaitingCode ? 'Verify Your Gmail' : 'Create Your Account',
      _AuthFlow.otpLogin =>
        _awaitingCode ? 'Enter Sign-In Code' : 'Sign In with Gmail Code',
      _AuthFlow.passwordReset =>
        _awaitingCode ? 'Set a New Password' : 'Reset Your Password',
      _AuthFlow.passwordLogin => 'Welcome Back',
    };
  }

  String _subtitle() {
    final email = _emailCtrl.text.trim();
    return switch (_flow) {
      _AuthFlow.register =>
        _awaitingCode
            ? 'Enter the 6-digit verification code sent to $email.'
            : 'Register to upload evidence, earn XP, and track your eco-streaks.',
      _AuthFlow.otpLogin =>
        _awaitingCode
            ? 'Enter the 6-digit sign-in code sent to $email.'
            : 'We will email a one-time 6-digit verification code to your Gmail.',
      _AuthFlow.passwordReset =>
        _awaitingCode
            ? 'Enter the 6-digit code sent to $email and choose a new password.'
            : 'Verify your Gmail with a 6-digit code to set a new password.',
      _AuthFlow.passwordLogin =>
        'Sign in with your email and password, or use a Gmail verification code.',
    };
  }

  Widget _buildGmailSetupNote({required bool dark}) {
    final borderColor = dark
        ? GqColors.sproutLime.withValues(alpha: 0.35)
        : GqColors.amber.withValues(alpha: 0.45);
    final bgColor = dark
        ? Colors.white.withValues(alpha: 0.09)
        : GqColors.amberBg;
    final titleColor = dark ? Colors.white : GqColors.forestDeep;
    final bodyColor = dark
        ? Colors.white.withValues(alpha: 0.84)
        : GqColors.inkMuted;
    final iconColor = dark ? GqColors.sproutLime : GqColors.amber;

    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.mark_email_unread_outlined,
                color: iconColor,
                size: 17,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Enable Real Gmail Verification (1-Minute Setup)',
                  style: TextStyle(
                    color: titleColor,
                    fontWeight: FontWeight.w700,
                    fontSize: 12.2,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 5),
          Text(
            'Add gmailSenderEmail & your 16-char Google App Password (gmailAppPassword) in yugmora1_server/config/passwords.yaml, then restart the server. Until then, password sign-in and account creation still work immediately.',
            style: TextStyle(
              color: bodyColor,
              fontSize: 11.4,
              height: 1.45,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCodeField({required VoidCallback onSubmit}) {
    return TextField(
      controller: _codeCtrl,
      keyboardType: TextInputType.number,
      maxLength: 6,
      textAlign: TextAlign.center,
      style: GqTheme.mono(
        fontSize: 22,
        fontWeight: FontWeight.w800,
        color: GqColors.forestDeep,
      ),
      decoration: const InputDecoration(
        labelText: '6-Digit Gmail Verification Code',
        hintText: '123456',
        counterText: '',
      ),
      onSubmitted: (_) => onSubmit(),
    );
  }

  Widget _buildPasswordField({
    required String label,
    required String hint,
    TextInputAction action = TextInputAction.done,
    VoidCallback? onSubmit,
  }) {
    return TextField(
      controller: _passwordCtrl,
      obscureText: _obscurePassword,
      textInputAction: action,
      onSubmitted: onSubmit == null ? null : (_) => onSubmit(),
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: const Icon(Icons.lock_outline_rounded),
        suffixIcon: IconButton(
          onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
          icon: Icon(
            _obscurePassword
                ? Icons.visibility_off_outlined
                : Icons.visibility_outlined,
          ),
        ),
      ),
    );
  }

  Widget _buildConfirmPasswordField({
    required String label,
    TextInputAction action = TextInputAction.next,
    VoidCallback? onSubmit,
  }) {
    return TextField(
      controller: _confirmCtrl,
      obscureText: _obscureConfirm,
      textInputAction: action,
      onSubmitted: onSubmit == null ? null : (_) => onSubmit(),
      decoration: InputDecoration(
        labelText: label,
        hintText: 'Re-enter your password',
        prefixIcon: const Icon(Icons.lock_reset_rounded),
        suffixIcon: IconButton(
          onPressed: () => setState(() => _obscureConfirm = !_obscureConfirm),
          icon: Icon(
            _obscureConfirm
                ? Icons.visibility_off_outlined
                : Icons.visibility_outlined,
          ),
        ),
      ),
    );
  }

  Widget _buildFormContent() {
    if (_flow == _AuthFlow.register && _awaitingCode) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (_info != null) ...[
            _InfoBox(_info!),
            const SizedBox(height: 14),
          ],
          _buildCodeField(onSubmit: _verifyCodeAndFinishRegistration),
          if (_error != null) ...[
            const SizedBox(height: 12),
            _ErrorBox(_error!),
          ],
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: _busy ? null : _verifyCodeAndFinishRegistration,
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 15),
            ),
            icon: _busy
                ? _btnSpinner()
                : const Icon(Icons.verified_rounded, size: 18),
            label: Text(
              _busy
                  ? 'Verifying & Creating Account...'
                  : 'Verify Code & Create Account',
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextButton(
                onPressed: _busy
                    ? null
                    : () => setState(() {
                        _awaitingCode = false;
                        _error = null;
                      }),
                child: const Text('Edit Details'),
              ),
              TextButton(
                onPressed: _busy ? null : _sendVerificationOrCreate,
                child: const Text('Resend Code'),
              ),
            ],
          ),
        ],
      );
    }

    if (_flow == _AuthFlow.otpLogin) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (_info != null) ...[
            _InfoBox(_info!),
            const SizedBox(height: 14),
          ],
          TextField(
            controller: _emailCtrl,
            enabled: !_awaitingCode && !_busy,
            keyboardType: TextInputType.emailAddress,
            textInputAction: _awaitingCode
                ? TextInputAction.next
                : TextInputAction.done,
            onSubmitted: (_) {
              if (!_awaitingCode) _sendLoginCode();
            },
            decoration: const InputDecoration(
              labelText: 'Gmail / Email Address *',
              hintText: 'you@gmail.com',
              prefixIcon: Icon(Icons.email_outlined),
            ),
          ),
          if (_awaitingCode) ...[
            const SizedBox(height: 12),
            _buildCodeField(onSubmit: _verifyLoginCode),
          ],
          if (_error != null) ...[
            const SizedBox(height: 12),
            _ErrorBox(_error!),
          ],
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: _busy
                ? null
                : (_awaitingCode ? _verifyLoginCode : _sendLoginCode),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 15),
            ),
            icon: _busy
                ? _btnSpinner()
                : Icon(
                    _awaitingCode
                        ? Icons.verified_user_rounded
                        : Icons.send_rounded,
                    size: 18,
                  ),
            label: Text(
              _busy
                  ? (_awaitingCode ? 'Verifying...' : 'Sending Code...')
                  : (_awaitingCode
                        ? 'Verify & Sign In'
                        : 'Send 6-Digit Sign-In Code'),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextButton(
                onPressed: _busy
                    ? null
                    : () => _switchFlow(_AuthFlow.passwordLogin),
                child: const Text('Use Password'),
              ),
              if (_awaitingCode)
                TextButton(
                  onPressed: _busy ? null : _sendLoginCode,
                  child: const Text('Resend Code'),
                ),
            ],
          ),
        ],
      );
    }

    if (_flow == _AuthFlow.passwordReset) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (_info != null) ...[
            _InfoBox(_info!),
            const SizedBox(height: 14),
          ],
          TextField(
            controller: _emailCtrl,
            enabled: !_awaitingCode && !_busy,
            keyboardType: TextInputType.emailAddress,
            textInputAction: _awaitingCode
                ? TextInputAction.next
                : TextInputAction.done,
            onSubmitted: (_) {
              if (!_awaitingCode) _sendResetCode();
            },
            decoration: const InputDecoration(
              labelText: 'Gmail / Email Address *',
              hintText: 'you@gmail.com',
              prefixIcon: Icon(Icons.email_outlined),
            ),
          ),
          if (_awaitingCode) ...[
            const SizedBox(height: 12),
            _buildCodeField(onSubmit: () {}),
            const SizedBox(height: 12),
            _buildPasswordField(
              label: 'New Password *',
              hint: 'Minimum 6 characters',
              action: TextInputAction.next,
            ),
            const SizedBox(height: 12),
            _buildConfirmPasswordField(
              label: 'Confirm New Password *',
              action: TextInputAction.done,
              onSubmit: _completePasswordReset,
            ),
          ],
          if (_error != null) ...[
            const SizedBox(height: 12),
            _ErrorBox(_error!),
          ],
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: _busy
                ? null
                : (_awaitingCode ? _completePasswordReset : _sendResetCode),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 15),
            ),
            icon: _busy
                ? _btnSpinner()
                : Icon(
                    _awaitingCode
                        ? Icons.lock_reset_rounded
                        : Icons.send_rounded,
                    size: 18,
                  ),
            label: Text(
              _busy
                  ? (_awaitingCode ? 'Updating Password...' : 'Sending Code...')
                  : (_awaitingCode
                        ? 'Reset Password & Sign In'
                        : 'Send Reset Code to Gmail'),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextButton(
                onPressed: _busy
                    ? null
                    : () => _switchFlow(_AuthFlow.passwordLogin),
                child: const Text('Back to Sign In'),
              ),
              if (_awaitingCode)
                TextButton(
                  onPressed: _busy ? null : _sendResetCode,
                  child: const Text('Resend Code'),
                ),
            ],
          ),
        ],
      );
    }

    // Default flows: passwordLogin or register (step 1)
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (_isRegisterTab) ...[
          TextField(
            controller: _nameCtrl,
            textInputAction: TextInputAction.next,
            decoration: const InputDecoration(
              labelText: 'Full Name *',
              hintText: 'e.g., Aarav Sharma',
              prefixIcon: Icon(Icons.badge_outlined),
            ),
          ),
          const SizedBox(height: 12),
        ],
        TextField(
          controller: _emailCtrl,
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.next,
          decoration: const InputDecoration(
            labelText: 'Gmail / Email Address *',
            hintText: 'you@gmail.com',
            prefixIcon: Icon(Icons.email_outlined),
          ),
        ),
        const SizedBox(height: 12),
        _buildPasswordField(
          label: 'Password *',
          hint: _isRegisterTab ? 'Minimum 6 characters' : 'Enter your password',
          action: _isRegisterTab ? TextInputAction.next : TextInputAction.done,
          onSubmit: _isRegisterTab ? null : _submitPasswordLogin,
        ),
        if (!_isRegisterTab) ...[
          const SizedBox(height: 6),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: _busy
                  ? null
                  : () => _switchFlow(_AuthFlow.passwordReset),
              style: TextButton.styleFrom(
                visualDensity: VisualDensity.compact,
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              ),
              child: const Text(
                'Forgot password?',
                style: TextStyle(fontSize: 12.5),
              ),
            ),
          ),
        ],
        if (_isRegisterTab) ...[
          const SizedBox(height: 12),
          _buildConfirmPasswordField(
            label: 'Confirm Password *',
            action: TextInputAction.next,
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _collegeCtrl,
            textInputAction: TextInputAction.next,
            decoration: const InputDecoration(
              labelText: 'College / University (optional)',
              hintText: 'For your college leaderboard',
              prefixIcon: Icon(Icons.school_outlined),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _communityCtrl,
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => _sendVerificationOrCreate(),
            decoration: const InputDecoration(
              labelText: 'Community / Neighborhood (optional)',
              hintText: 'e.g., Green Park Society',
              prefixIcon: Icon(Icons.location_city_outlined),
            ),
          ),
        ],
        if (_info != null) ...[
          const SizedBox(height: 12),
          _InfoBox(_info!),
        ],
        if (_error != null) ...[
          const SizedBox(height: 12),
          _ErrorBox(_error!),
        ],
        const SizedBox(height: 16),
        ElevatedButton.icon(
          onPressed: _busy
              ? null
              : (_isRegisterTab
                    ? _sendVerificationOrCreate
                    : _submitPasswordLogin),
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 15),
          ),
          icon: _busy
              ? _btnSpinner()
              : Icon(
                  _isRegisterTab
                      ? (_gmailConfigured == true
                            ? Icons.send_rounded
                            : Icons.person_add_alt_1_rounded)
                      : Icons.login_rounded,
                  size: 18,
                ),
          label: Text(
            _busy
                ? (_isRegisterTab
                      ? (_gmailConfigured == true
                            ? 'Sending Verification Code...'
                            : 'Creating Account...')
                      : 'Signing In...')
                : (_isRegisterTab
                      ? (_gmailConfigured == true
                            ? 'Send Verification Code to Gmail'
                            : 'Create My Account')
                      : 'Sign In'),
          ),
        ),
        if (!_isRegisterTab) ...[
          const SizedBox(height: 10),
          OutlinedButton.icon(
            onPressed: _busy ? null : () => _switchFlow(_AuthFlow.otpLogin),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 13),
            ),
            icon: const Icon(Icons.mark_email_read_outlined, size: 18),
            label: const Text('Sign in with Gmail Verification Code'),
          ),
        ],
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              _isRegisterTab
                  ? 'Already have an account?'
                  : "Don't have an account yet?",
              style: const TextStyle(
                fontSize: 13,
                color: GqColors.inkMuted,
              ),
            ),
            TextButton(
              onPressed: _busy
                  ? null
                  : () => _switchFlow(
                      _isRegisterTab
                          ? _AuthFlow.passwordLogin
                          : _AuthFlow.register,
                    ),
              child: Text(_isRegisterTab ? 'Sign In' : 'Create Account'),
            ),
          ],
        ),
      ],
    );
  }

  Widget _btnSpinner() => const SizedBox(
    width: 17,
    height: 17,
    child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
  );

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.sizeOf(context).width >= 880;
    final disableMotion = MediaQuery.disableAnimationsOf(context);

    final brandCard = GqGlassPanel(
      variant: GqGlassVariant.emerald,
      borderRadius: 28,
      blurSigma: 22,
      enableSheen: true,
      padding: const EdgeInsets.all(36),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          const GqPageEntrance(
            child: GreenQuestLogo(darkBackground: true, size: 38),
          ),
          const SizedBox(height: 24),
          GqPageEntrance(
            delay: const Duration(milliseconds: 90),
            child: Text(
              'Turn everyday eco-action into verified achievements.',
              style: GqTheme.display(
                fontSize: isWide ? 32 : 26,
                color: Colors.white,
                height: 1.15,
              ),
            ),
          ),
          const SizedBox(height: 14),
          GqPageEntrance(
            delay: const Duration(milliseconds: 160),
            child: Text(
              'Create your GreenQuest AI account to upload activity evidence, verify completions with AI duplicate checks, earn server-secured XP, and climb leaderboards.',
              style: TextStyle(
                fontSize: 14.5,
                color: Colors.white.withValues(alpha: 0.88),
                height: 1.55,
              ),
            ),
          ),
          const SizedBox(height: 24),
          const GqStaggeredItem(
            index: 1,
            child: _AuthPoint(
              Icons.mark_email_read_rounded,
              '6-digit Gmail verification for signup, sign-in & password reset',
            ),
          ),
          const SizedBox(height: 12),
          const GqStaggeredItem(
            index: 2,
            child: _AuthPoint(
              Icons.verified_rounded,
              'PBKDF2-HMAC-SHA256 password security & Serverpod sessions',
            ),
          ),
          const SizedBox(height: 12),
          const GqStaggeredItem(
            index: 3,
            child: _AuthPoint(
              Icons.shield_rounded,
              'AI duplicate (SHA-256 + dHash) & visual verification on every photo',
            ),
          ),
          const SizedBox(height: 12),
          const GqStaggeredItem(
            index: 4,
            child: _AuthPoint(
              Icons.privacy_tip_rounded,
              'Full privacy control over public showcase display',
            ),
          ),
          if (_gmailConfigured == false) ...[
            const SizedBox(height: 22),
            _buildGmailSetupNote(dark: true),
          ],
        ],
      ),
    );

    final formCard = GqPageEntrance(
      offsetY: 20,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 470),
        child: GqGlassPanel(
          variant: GqGlassVariant.heroForm,
          borderRadius: 28,
          blurSigma: 24,
          enableSheen: true,
          padding: const EdgeInsets.all(26),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton.icon(
                  onPressed: widget.onBackToLanding,
                  icon: const Icon(Icons.arrow_back_rounded, size: 18),
                  label: const Text('Back to GreenQuest AI'),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                _heading(),
                style: GqTheme.display(
                  fontSize: 28,
                  color: GqColors.forestDeep,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                _subtitle(),
                style: const TextStyle(
                  color: GqColors.inkMuted,
                  fontSize: 13.5,
                ),
              ),
              const SizedBox(height: 18),
              SegmentedButton<bool>(
                segments: const [
                  ButtonSegment<bool>(
                    value: false,
                    label: Text('Sign In'),
                    icon: Icon(Icons.login_rounded, size: 17),
                  ),
                  ButtonSegment<bool>(
                    value: true,
                    label: Text('Create Account'),
                    icon: Icon(Icons.person_add_rounded, size: 17),
                  ),
                ],
                selected: {_isRegisterTab},
                onSelectionChanged: (s) => _switchFlow(
                  s.first ? _AuthFlow.register : _AuthFlow.passwordLogin,
                ),
              ),
              if (_gmailConfigured == false) ...[
                const SizedBox(height: 14),
                _buildGmailSetupNote(dark: false),
              ],
              const SizedBox(height: 18),
              AnimatedSwitcher(
                duration: disableMotion
                    ? Duration.zero
                    : const Duration(milliseconds: 240),
                switchInCurve: Curves.easeOutCubic,
                child: KeyedSubtree(
                  key: ValueKey('${_flow.name}_$_awaitingCode'),
                  child: _buildFormContent(),
                ),
              ),
            ],
          ),
        ),
      ),
    );

    return GqNatureGlassBackdrop(
      artworkOpacity: 0.78,
      artworkBlur: 3.5,
      showLeaves: true,
      child: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: isWide ? 36 : 18,
            vertical: isWide ? 36 : 24,
          ),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1120),
            child: isWide
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(flex: 5, child: brandCard),
                      const SizedBox(width: 34),
                      Expanded(
                        flex: 5,
                        child: Center(child: formCard),
                      ),
                    ],
                  )
                : Column(
                    children: [
                      formCard,
                      const SizedBox(height: 22),
                      brandCard,
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

class _InfoBox extends StatelessWidget {
  final String message;
  const _InfoBox(this.message);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: GqColors.mintWash,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: GqColors.mintBorder),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.mark_email_read_rounded,
            color: GqColors.emerald,
            size: 19,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              message,
              style: const TextStyle(
                fontSize: 12.5,
                color: GqColors.forestDeep,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ErrorBox extends StatelessWidget {
  final String message;
  const _ErrorBox(this.message);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: GqColors.dangerBg,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: GqColors.danger.withValues(alpha: 0.3),
        ),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.error_outline_rounded,
            color: GqColors.danger,
            size: 18,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              message,
              style: const TextStyle(
                color: GqColors.danger,
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AuthPoint extends StatelessWidget {
  final IconData icon;
  final String text;
  const _AuthPoint(this.icon, this.text);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: GqColors.sproutLime, size: 18),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.9),
              fontSize: 13.5,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}
