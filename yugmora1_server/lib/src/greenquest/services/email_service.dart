import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:serverpod/serverpod.dart';

class EmailDeliveryResult {
  final bool sent;
  final bool smtpConfigured;
  final String? error;

  const EmailDeliveryResult({
    required this.sent,
    required this.smtpConfigured,
    this.error,
  });
}

/// Sends transactional emails (6-digit registration verification codes &
/// account-created welcome confirmations) via Gmail SMTP through the Python
/// helper service (`ai_service/app.py` `/send-email`).
class EmailService {
  EmailService._();

  static const String _defaultServiceUrl = 'http://127.0.0.1:8095';

  static String? _senderEmail(Session session) {
    final fromPass = session.passwords['gmailSenderEmail']?.trim();
    if (fromPass != null && fromPass.isNotEmpty) return fromPass;
    final fromEnv = Platform.environment['GREENQUEST_GMAIL_USER']?.trim();
    if (fromEnv != null && fromEnv.isNotEmpty) return fromEnv;
    return null;
  }

  static String? _appPassword(Session session) {
    final fromPass = session.passwords['gmailAppPassword']
        ?.replaceAll(' ', '')
        .trim();
    if (fromPass != null && fromPass.isNotEmpty) return fromPass;
    final fromEnv = Platform.environment['GREENQUEST_GMAIL_APP_PASSWORD']
        ?.replaceAll(' ', '')
        .trim();
    if (fromEnv != null && fromEnv.isNotEmpty) return fromEnv;
    return null;
  }

  /// Returns `true` when Gmail SMTP credentials are configured.
  static bool isConfigured(Session session) {
    return _senderEmail(session) != null && _appPassword(session) != null;
  }

  /// Sends the 6-digit account verification code to [toEmail].
  static Future<EmailDeliveryResult> sendVerificationCode(
    Session session, {
    required String toEmail,
    required String fullName,
    required String code,
  }) async {
    const htmlEsc = HtmlEscape();
    final safeName = fullName.trim().isEmpty
        ? 'Eco Challenger'
        : fullName.trim();
    final escapedName = htmlEsc.convert(safeName);
    final escapedCode = htmlEsc.convert(code);
    final subject = 'Your GreenQuest AI Verification Code: $code';
    final textBody =
        '''
Hi $safeName,

Welcome to GreenQuest AI ("Solve Challenges. Earn Rewards. Save Our Planet.")!

Your 6-digit account verification code is:

    $code

This code expires in 15 minutes. Enter it on the GreenQuest AI Create Account page to activate your account.

If you did not request this code, you can safely ignore this message.

— GreenQuest AI Team
''';

    final htmlBody =
        '''
<div style="font-family: 'Segoe UI', Arial, sans-serif; max-width: 540px; margin: 0 auto; padding: 24px; background: #F4F7F3; border-radius: 14px;">
  <div style="background: #0A2A1E; color: #ffffff; padding: 20px 24px; border-radius: 12px 12px 0 0;">
    <h2 style="margin: 0; font-size: 20px;">GreenQuest <span style="color: #BEF264;">AI</span></h2>
    <p style="margin: 6px 0 0; font-size: 13px; color: #D1FAE5;">Solve Challenges. Earn Rewards. Save Our Planet.</p>
  </div>
  <div style="background: #ffffff; padding: 24px; border-radius: 0 0 12px 12px; border: 1px solid #DCE6D9;">
    <p style="margin-top: 0; color: #102019; font-size: 15px;">Hi <strong>$escapedName</strong>,</p>
    <p style="color: #4D6359; font-size: 14px; line-height: 1.55;">Use the verification code below to confirm your Gmail address and finish creating your GreenQuest AI account:</p>
    <div style="margin: 22px 0; padding: 16px; background: #ECFDF5; border: 1px solid #A7F3D0; border-radius: 10px; text-align: center;">
      <span style="font-family: monospace; font-size: 32px; font-weight: 800; letter-spacing: 6px; color: #0A2A1E;">$escapedCode</span>
    </div>
    <p style="color: #738A7F; font-size: 12.5px;">This code expires in 15 minutes. If you didn't request this, you can safely ignore this email.</p>
  </div>
</div>
''';

    return _send(
      session,
      toEmail: toEmail,
      subject: subject,
      textBody: textBody,
      htmlBody: htmlBody,
    );
  }

  /// Sends a 6-digit one-time sign-in code to [toEmail].
  static Future<EmailDeliveryResult> sendLoginOtpCode(
    Session session, {
    required String toEmail,
    required String fullName,
    required String code,
  }) async {
    const htmlEsc = HtmlEscape();
    final safeName = fullName.trim().isEmpty
        ? 'Eco Challenger'
        : fullName.trim();
    final escapedName = htmlEsc.convert(safeName);
    final escapedCode = htmlEsc.convert(code);
    final subject = 'Your GreenQuest AI Sign-In Code: $code';
    final textBody =
        '''
Hi $safeName,

Use this 6-digit verification code to sign in to your GreenQuest AI account:

    $code

This code expires in 15 minutes. If you did not try to sign in, you can safely ignore this email.

— GreenQuest AI Team
''';

    final htmlBody =
        '''
<div style="font-family: 'Segoe UI', Arial, sans-serif; max-width: 540px; margin: 0 auto; padding: 24px; background: #F4F7F3; border-radius: 14px;">
  <div style="background: #0A2A1E; color: #ffffff; padding: 20px 24px; border-radius: 12px 12px 0 0;">
    <h2 style="margin: 0; font-size: 20px;">GreenQuest <span style="color: #BEF264;">AI</span></h2>
    <p style="margin: 6px 0 0; font-size: 13px; color: #D1FAE5;">Gmail Sign-In Verification</p>
  </div>
  <div style="background: #ffffff; padding: 24px; border-radius: 0 0 12px 12px; border: 1px solid #DCE6D9;">
    <p style="margin-top: 0; color: #102019; font-size: 15px;">Hi <strong>$escapedName</strong>,</p>
    <p style="color: #4D6359; font-size: 14px; line-height: 1.55;">Enter this 6-digit verification code to sign in to GreenQuest AI:</p>
    <div style="margin: 22px 0; padding: 16px; background: #ECFDF5; border: 1px solid #A7F3D0; border-radius: 10px; text-align: center;">
      <span style="font-family: monospace; font-size: 32px; font-weight: 800; letter-spacing: 6px; color: #0A2A1E;">$escapedCode</span>
    </div>
    <p style="color: #738A7F; font-size: 12.5px;">This code expires in 15 minutes. If you didn't request this sign-in, you can safely ignore this email.</p>
  </div>
</div>
''';

    return _send(
      session,
      toEmail: toEmail,
      subject: subject,
      textBody: textBody,
      htmlBody: htmlBody,
    );
  }

  /// Sends a welcome / account-created confirmation message to [toEmail].
  static Future<EmailDeliveryResult> sendWelcomeEmail(
    Session session, {
    required String toEmail,
    required String fullName,
    required String username,
  }) async {
    const htmlEsc = HtmlEscape();
    final safeName = fullName.trim().isEmpty
        ? 'Eco Challenger'
        : fullName.trim();
    final escapedName = htmlEsc.convert(safeName);
    final escapedUsername = htmlEsc.convert(username);
    const subject = 'Welcome to GreenQuest AI — Your Account is Ready!';
    final textBody =
        '''
Hi $safeName,

Your GreenQuest AI account (@$username) has been created successfully!

You can now:
• Explore 8 sustainability categories (Easy 50 XP to Expert 500 XP)
• Upload activity evidence photos in the Upload Evidence portal
• Earn server-verified XP, unlock badges, maintain daily streaks, and climb leaderboards

Solve Challenges. Earn Rewards. Save Our Planet.

— GreenQuest AI Team
''';

    final htmlBody =
        '''
<div style="font-family: 'Segoe UI', Arial, sans-serif; max-width: 540px; margin: 0 auto; padding: 24px; background: #F4F7F3; border-radius: 14px;">
  <div style="background: #0A2A1E; color: #ffffff; padding: 20px 24px; border-radius: 12px 12px 0 0;">
    <h2 style="margin: 0; font-size: 20px;">Welcome to GreenQuest <span style="color: #BEF264;">AI</span></h2>
    <p style="margin: 6px 0 0; font-size: 13px; color: #D1FAE5;">Account Created Successfully</p>
  </div>
  <div style="background: #ffffff; padding: 24px; border-radius: 0 0 12px 12px; border: 1px solid #DCE6D9;">
    <p style="margin-top: 0; color: #102019; font-size: 15px;">Hi <strong>$escapedName</strong>,</p>
    <p style="color: #4D6359; font-size: 14px; line-height: 1.55;">
      Your GreenQuest AI account (<strong>@$escapedUsername</strong>) is active and ready!
    </p>
    <ul style="color: #4D6359; font-size: 14px; line-height: 1.7; padding-left: 20px;">
      <li>Explore environmental challenges across 8 real-world categories</li>
      <li>Upload activity photos in the <strong>Upload Evidence</strong> portal for AI verification</li>
      <li>Earn XP, unlock badges, maintain streaks, and climb the leaderboard</li>
    </ul>
    <p style="margin-bottom: 0; color: #15803D; font-weight: 700; font-size: 13.5px;">Solve Challenges. Earn Rewards. Save Our Planet.</p>
  </div>
</div>
''';

    return _send(
      session,
      toEmail: toEmail,
      subject: subject,
      textBody: textBody,
      htmlBody: htmlBody,
    );
  }

  /// Sends a password reset code to [toEmail].
  static Future<EmailDeliveryResult> sendPasswordResetCode(
    Session session, {
    required String toEmail,
    required String code,
  }) async {
    const htmlEsc = HtmlEscape();
    final escapedCode = htmlEsc.convert(code);
    final subject = 'GreenQuest AI Password Reset Code: $code';
    final textBody =
        '''
Hello,

Your GreenQuest AI password reset verification code is:

    $code

This code expires in 15 minutes. If you did not request a password reset, you can safely ignore this email.

— GreenQuest AI Team
''';
    final htmlBody =
        '''
<div style="font-family: 'Segoe UI', Arial, sans-serif; max-width: 540px; margin: 0 auto; padding: 24px; background: #F4F7F3; border-radius: 14px;">
  <div style="background: #0A2A1E; color: #ffffff; padding: 20px 24px; border-radius: 12px 12px 0 0;">
    <h2 style="margin: 0; font-size: 20px;">GreenQuest <span style="color: #BEF264;">AI</span></h2>
    <p style="margin: 6px 0 0; font-size: 13px; color: #D1FAE5;">Password Reset Verification</p>
  </div>
  <div style="background: #ffffff; padding: 24px; border-radius: 0 0 12px 12px; border: 1px solid #DCE6D9;">
    <p style="margin-top: 0; color: #102019; font-size: 15px;">Hello,</p>
    <p style="color: #4D6359; font-size: 14px; line-height: 1.55;">Use this 6-digit verification code to reset your GreenQuest AI password:</p>
    <div style="margin: 22px 0; padding: 16px; background: #ECFDF5; border: 1px solid #A7F3D0; border-radius: 10px; text-align: center;">
      <span style="font-family: monospace; font-size: 32px; font-weight: 800; letter-spacing: 6px; color: #0A2A1E;">$escapedCode</span>
    </div>
    <p style="color: #738A7F; font-size: 12.5px;">This code expires in 15 minutes. If you didn't request this reset, you can safely ignore this email.</p>
  </div>
</div>
''';
    return _send(
      session,
      toEmail: toEmail,
      subject: subject,
      textBody: textBody,
      htmlBody: htmlBody,
    );
  }

  static Future<EmailDeliveryResult> _send(
    Session session, {
    required String toEmail,
    required String subject,
    required String textBody,
    required String htmlBody,
  }) async {
    final sender = _senderEmail(session);
    final appPassword = _appPassword(session);
    if (sender == null || appPassword == null) {
      return const EmailDeliveryResult(
        sent: false,
        smtpConfigured: false,
        error:
            'Gmail SMTP is not configured. Add gmailSenderEmail and gmailAppPassword in yugmora1_server/config/passwords.yaml.',
      );
    }

    final baseUrl = session.passwords['aiServiceUrl']?.trim().isNotEmpty == true
        ? session.passwords['aiServiceUrl']!.trim()
        : (Platform.environment['GREENQUEST_AI_URL']?.trim().isNotEmpty == true
              ? Platform.environment['GREENQUEST_AI_URL']!.trim()
              : _defaultServiceUrl);
    final apiKey =
        session.passwords['aiServiceApiKey']?.trim().isNotEmpty == true
        ? session.passwords['aiServiceApiKey']!.trim()
        : (Platform.environment['GREENQUEST_AI_API_KEY']?.trim().isNotEmpty ==
                  true
              ? Platform.environment['GREENQUEST_AI_API_KEY']!.trim()
              : 'greenquest-local-dev-key');

    try {
      final resp = await http
          .post(
            Uri.parse('$baseUrl/send-email'),
            headers: {
              'Content-Type': 'application/json',
              'X-AI-Service-Key': apiKey,
            },
            body: jsonEncode({
              'sender_email': sender,
              'app_password': appPassword,
              'to_email': toEmail,
              'subject': subject,
              'text_body': textBody,
              'html_body': htmlBody,
            }),
          )
          .timeout(const Duration(seconds: 20));

      Map<String, dynamic> data;
      try {
        final decoded = jsonDecode(resp.body);
        if (decoded is! Map<String, dynamic>) {
          return EmailDeliveryResult(
            sent: false,
            smtpConfigured: true,
            error:
                'Email service returned unexpected response (HTTP ${resp.statusCode}).',
          );
        }
        data = decoded;
      } catch (_) {
        return EmailDeliveryResult(
          sent: false,
          smtpConfigured: true,
          error:
              'Email service returned an unreadable response (HTTP ${resp.statusCode}).',
        );
      }
      final sent = data['sent'] == true;
      final configured = data['smtp_configured'] != false;
      final err = data['error']?.toString();
      return EmailDeliveryResult(
        sent: sent,
        smtpConfigured: configured,
        error: err,
      );
    } catch (e) {
      session.log('Email service request failed: $e', level: LogLevel.warning);
      return EmailDeliveryResult(
        sent: false,
        smtpConfigured: true,
        error: 'Could not reach email service ($e).',
      );
    }
  }
}
