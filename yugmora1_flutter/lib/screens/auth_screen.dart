// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:yugmora1_client/yugmora1_client.dart';

import '../client.dart';
import '../theme/gq_theme.dart';
import '../widgets/gq_widgets.dart';

/// GreenQuest AI authentication screen supporting:
/// 1. Direct Account Creation (Name, Email, Password, optional College/Community)
/// 2. Instant Email & Password Sign In (Serverpod EmailIdp + JWT session)
/// 3. Optional Serverpod Email OTP widget (for cloud deployments with SMTP/email)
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
  late bool _isRegister;
  bool _showOtpOption = false;
  bool _obscurePassword = true;
  bool _obscureConfirm = true;
  bool _busy = false;
  String? _error;

  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();
  final _collegeCtrl = TextEditingController();
  final _communityCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _isRegister = widget.startInRegisterMode;
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    _confirmCtrl.dispose();
    _collegeCtrl.dispose();
    _communityCtrl.dispose();
    super.dispose();
  }

  String _formatError(Object e) {
    if (e is GreenQuestException) return e.message;
    final text = e.toString();
    if (text.contains('GreenQuestException')) {
      return text
          .replaceFirst(RegExp(r'^.*message:\s*'), '')
          .replaceAll(')', '');
    }
    return text.replaceFirst('Exception: ', '');
  }

  Future<void> _submit() async {
    setState(() => _error = null);

    final email = _emailCtrl.text.trim();
    final password = _passwordCtrl.text;

    if (email.isEmpty || !email.contains('@')) {
      setState(() => _error = 'Please enter a valid email address.');
      return;
    }

    if (_isRegister) {
      final name = _nameCtrl.text.trim();
      if (name.length < 2) {
        setState(
          () => _error = 'Please enter your full name (at least 2 characters).',
        );
        return;
      }
      if (password.length < 6) {
        setState(() => _error = 'Password must be at least 6 characters long.');
        return;
      }
      if (password != _confirmCtrl.text) {
        setState(() => _error = 'Passwords do not match.');
        return;
      }
    } else if (password.isEmpty) {
      setState(() => _error = 'Please enter your password.');
      return;
    }

    setState(() => _busy = true);
    try {
      final AuthSuccess authSuccess;
      if (_isRegister) {
        authSuccess = await client.gqAuth.register(
          fullName: _nameCtrl.text.trim(),
          email: email,
          password: password,
          college: _collegeCtrl.text.trim().isEmpty
              ? null
              : _collegeCtrl.text.trim(),
          community: _communityCtrl.text.trim().isEmpty
              ? null
              : _communityCtrl.text.trim(),
        );
      } else {
        authSuccess = await client.gqAuth.login(
          email: email,
          password: password,
        );
      }

      await client.auth.updateSignedInUser(authSuccess);

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _isRegister
                ? 'Account created! Welcome to GreenQuest AI.'
                : 'Signed in to GreenQuest AI!',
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

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.sizeOf(context).width >= 880;

    final brandPanel = Container(
      padding: const EdgeInsets.all(40),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [GqColors.forestDeep, GqColors.forestMid],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const GreenQuestLogo(darkBackground: true, size: 38),
          const SizedBox(height: 28),
          Text(
            'Turn everyday eco-action into verified achievements.',
            style: GqTheme.display(
              fontSize: 32,
              color: Colors.white,
              height: 1.15,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Create your own GreenQuest AI account instantly with email & password. Submit activity photos, run AI duplicate checks, earn server-verified XP, and climb leaderboards.',
            style: TextStyle(
              fontSize: 14.5,
              color: Colors.white.withValues(alpha: 0.8),
              height: 1.6,
            ),
          ),
          const SizedBox(height: 28),
          _AuthPoint(
            Icons.person_add_alt_1_rounded,
            'Instant account creation — no waiting for local email codes',
          ),
          const SizedBox(height: 12),
          _AuthPoint(
            Icons.verified_rounded,
            'Secure Serverpod password hashing & JWT sessions',
          ),
          const SizedBox(height: 12),
          _AuthPoint(
            Icons.shield_rounded,
            'AI duplicate (SHA-256 + dHash) & visual verification on every photo',
          ),
          const SizedBox(height: 12),
          _AuthPoint(
            Icons.privacy_tip_rounded,
            'Full privacy control over public showcase display',
          ),
          const SizedBox(height: 28),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.white.withValues(alpha: 0.14)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.info_outline_rounded,
                  color: GqColors.sproutLime,
                  size: 18,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Why no Gmail code locally? In local development, Serverpod does not send emails to Gmail (OTP codes are only printed in server logs). Use Create Account / Password Sign In right here — real Gmail delivery works automatically once published to Serverpod Cloud.',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.86),
                      fontSize: 12,
                      height: 1.45,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );

    final formPanel = Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(32),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 460),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextButton.icon(
                onPressed: widget.onBackToLanding,
                icon: const Icon(Icons.arrow_back_rounded, size: 18),
                label: const Text('Back to GreenQuest AI'),
              ),
              const SizedBox(height: 12),
              Text(
                _isRegister ? 'Create Your Account' : 'Welcome Back',
                style: GqTheme.display(
                  fontSize: 28,
                  color: GqColors.forestDeep,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                _isRegister
                    ? 'Register in seconds to upload evidence, earn XP, and track your eco-streaks.'
                    : 'Sign in with your email and password to continue your green journey.',
                style: const TextStyle(color: GqColors.inkMuted, fontSize: 14),
              ),
              const SizedBox(height: 20),
              GqSurfaceCard(
                padding: const EdgeInsets.all(22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Mode switcher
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
                      selected: {_isRegister},
                      onSelectionChanged: (s) {
                        setState(() {
                          _isRegister = s.first;
                          _error = null;
                          _showOtpOption = false;
                        });
                      },
                    ),
                    const SizedBox(height: 20),
                    if (_showOtpOption) ...[
                      Container(
                        padding: const EdgeInsets.all(10),
                        margin: const EdgeInsets.only(bottom: 12),
                        decoration: BoxDecoration(
                          color: GqColors.amberBg,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: GqColors.amber.withValues(alpha: 0.35),
                          ),
                        ),
                        child: const Text(
                          'Local dev note: OTP codes print in the Serverpod server console log instead of Gmail. Use Email & Password above for instant access.',
                          style: TextStyle(fontSize: 12, color: GqColors.amber),
                        ),
                      ),
                      SignInWidget(
                        client: client,
                        onAuthenticated: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Signed in to GreenQuest AI!'),
                              backgroundColor: GqColors.emerald,
                            ),
                          );
                          widget.onAuthenticated();
                        },
                        onError: (error) {
                          setState(
                            () => _error = 'Authentication error: $error',
                          );
                        },
                      ),
                      const SizedBox(height: 8),
                      TextButton(
                        onPressed: () => setState(() => _showOtpOption = false),
                        child: const Text('Back to Email & Password'),
                      ),
                    ] else ...[
                      if (_isRegister) ...[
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
                          labelText: 'Email Address *',
                          hintText: 'you@example.com',
                          prefixIcon: Icon(Icons.email_outlined),
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _passwordCtrl,
                        obscureText: _obscurePassword,
                        textInputAction: _isRegister
                            ? TextInputAction.next
                            : TextInputAction.done,
                        onSubmitted: (_) {
                          if (!_isRegister && !_busy) _submit();
                        },
                        decoration: InputDecoration(
                          labelText: 'Password *',
                          hintText: _isRegister
                              ? 'Minimum 6 characters'
                              : 'Enter your password',
                          prefixIcon: const Icon(Icons.lock_outline_rounded),
                          suffixIcon: IconButton(
                            onPressed: () => setState(
                              () => _obscurePassword = !_obscurePassword,
                            ),
                            icon: Icon(
                              _obscurePassword
                                  ? Icons.visibility_off_outlined
                                  : Icons.visibility_outlined,
                            ),
                          ),
                        ),
                      ),
                      if (_isRegister) ...[
                        const SizedBox(height: 12),
                        TextField(
                          controller: _confirmCtrl,
                          obscureText: _obscureConfirm,
                          textInputAction: TextInputAction.next,
                          decoration: InputDecoration(
                            labelText: 'Confirm Password *',
                            hintText: 'Re-enter your password',
                            prefixIcon: const Icon(Icons.lock_reset_rounded),
                            suffixIcon: IconButton(
                              onPressed: () => setState(
                                () => _obscureConfirm = !_obscureConfirm,
                              ),
                              icon: Icon(
                                _obscureConfirm
                                    ? Icons.visibility_off_outlined
                                    : Icons.visibility_outlined,
                              ),
                            ),
                          ),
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
                          onSubmitted: (_) {
                            if (!_busy) _submit();
                          },
                          decoration: const InputDecoration(
                            labelText: 'Community / Neighborhood (optional)',
                            hintText: 'e.g., Green Park Society',
                            prefixIcon: Icon(Icons.location_city_outlined),
                          ),
                        ),
                      ],
                      if (_error != null) ...[
                        const SizedBox(height: 14),
                        Container(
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
                                  _error!,
                                  style: const TextStyle(
                                    color: GqColors.danger,
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                      const SizedBox(height: 18),
                      ElevatedButton.icon(
                        onPressed: _busy ? null : _submit,
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 15),
                        ),
                        icon: _busy
                            ? const SizedBox(
                                width: 17,
                                height: 17,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : Icon(
                                _isRegister
                                    ? Icons.person_add_alt_1_rounded
                                    : Icons.login_rounded,
                                size: 18,
                              ),
                        label: Text(
                          _busy
                              ? (_isRegister
                                    ? 'Creating Account...'
                                    : 'Signing In...')
                              : (_isRegister ? 'Create My Account' : 'Sign In'),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            _isRegister
                                ? 'Already have an account?'
                                : "Don't have an account yet?",
                            style: const TextStyle(
                              fontSize: 13,
                              color: GqColors.inkMuted,
                            ),
                          ),
                          TextButton(
                            onPressed: () => setState(() {
                              _isRegister = !_isRegister;
                              _error = null;
                            }),
                            child: Text(
                              _isRegister ? 'Sign In' : 'Create Account',
                            ),
                          ),
                        ],
                      ),
                      const Divider(height: 20),
                      Center(
                        child: TextButton.icon(
                          onPressed: () =>
                              setState(() => _showOtpOption = true),
                          icon: const Icon(
                            Icons.mark_email_read_outlined,
                            size: 16,
                          ),
                          label: const Text(
                            'Or use Email Verification Code (OTP)',
                            style: TextStyle(fontSize: 12.5),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );

    if (isWide) {
      return Row(
        children: [
          Expanded(flex: 5, child: brandPanel),
          Expanded(flex: 6, child: formPanel),
        ],
      );
    }

    return SingleChildScrollView(
      child: Column(
        children: [
          formPanel,
          brandPanel,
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
