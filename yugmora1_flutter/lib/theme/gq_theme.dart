// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yugmora1_client/yugmora1_client.dart';

/// GreenQuest AI visual design tokens — botanical editorial civic-tech palette.
class GqColors {
  GqColors._();

  static const Color forestDeep = Color(0xFF0A2A1E);
  static const Color forestMid = Color(0xFF124231);
  static const Color forestSoft = Color(0xFF1E5D45);
  static const Color emerald = Color(0xFF15803D);
  static const Color emeraldBright = Color(0xFF22C55E);
  static const Color sproutLime = Color(0xFFBEF264);
  static const Color mintWash = Color(0xFFECFDF5);
  static const Color mintBorder = Color(0xFFA7F3D0);

  static const Color paper = Color(0xFFF4F7F3);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceAlt = Color(0xFFEEF4EC);
  static const Color border = Color(0xFFDCE6D9);
  static const Color ink = Color(0xFF102019);
  static const Color inkMuted = Color(0xFF4D6359);
  static const Color inkSubtle = Color(0xFF738A7F);

  static const Color amber = Color(0xFFB45309);
  static const Color amberBg = Color(0xFFFFFBEB);
  static const Color orange = Color(0xFFC2410C);
  static const Color orangeBg = Color(0xFFFFF7ED);
  static const Color purple = Color(0xFF6D28D9);
  static const Color purpleBg = Color(0xFFF5F3FF);
  static const Color danger = Color(0xFFB91C1C);
  static const Color dangerBg = Color(0xFFFEF2F2);
  static const Color sky = Color(0xFF0369A1);
  static const Color skyBg = Color(0xFFF0F9FF);

  static Color fromHex(String hex, {Color fallback = emerald}) {
    final cleaned = hex.replaceAll('#', '').trim();
    if (cleaned.length == 6) {
      final val = int.tryParse('FF$cleaned', radix: 16);
      if (val != null) return Color(val);
    }
    return fallback;
  }

  static Color difficultyColor(ChallengeDifficulty d) => switch (d) {
    ChallengeDifficulty.easy => emerald,
    ChallengeDifficulty.medium => amber,
    ChallengeDifficulty.hard => orange,
    ChallengeDifficulty.expert => purple,
  };

  static Color difficultyBg(ChallengeDifficulty d) => switch (d) {
    ChallengeDifficulty.easy => mintWash,
    ChallengeDifficulty.medium => amberBg,
    ChallengeDifficulty.hard => orangeBg,
    ChallengeDifficulty.expert => purpleBg,
  };

  static String difficultyLabel(ChallengeDifficulty d) => switch (d) {
    ChallengeDifficulty.easy => 'Easy',
    ChallengeDifficulty.medium => 'Medium',
    ChallengeDifficulty.hard => 'Hard',
    ChallengeDifficulty.expert => 'Expert',
  };

  static String statusLabel(SubmissionStatus s) => switch (s) {
    SubmissionStatus.pending => 'Pending',
    SubmissionStatus.aiVerified => 'AI Verified',
    SubmissionStatus.approved => 'Approved',
    SubmissionStatus.rejected => 'Rejected',
    SubmissionStatus.needsManualReview => 'Needs Review',
  };

  static Color statusColor(SubmissionStatus s) => switch (s) {
    SubmissionStatus.pending => sky,
    SubmissionStatus.aiVerified => emerald,
    SubmissionStatus.approved => emerald,
    SubmissionStatus.rejected => danger,
    SubmissionStatus.needsManualReview => amber,
  };

  static Color statusBg(SubmissionStatus s) => switch (s) {
    SubmissionStatus.pending => skyBg,
    SubmissionStatus.aiVerified => mintWash,
    SubmissionStatus.approved => mintWash,
    SubmissionStatus.rejected => dangerBg,
    SubmissionStatus.needsManualReview => amberBg,
  };

  static IconData iconFromName(String name) => switch (name) {
    'delete_sweep' => Icons.delete_sweep_rounded,
    'park' => Icons.park_rounded,
    'block' => Icons.do_not_disturb_on_rounded,
    'water_drop' => Icons.water_drop_rounded,
    'recycling' => Icons.recycling_rounded,
    'cleaning_services' => Icons.cleaning_services_rounded,
    'bolt' => Icons.bolt_rounded,
    'eco' => Icons.eco_rounded,
    'volunteer_activism' => Icons.volunteer_activism_rounded,
    'public' => Icons.public_rounded,
    'spa' => Icons.spa_rounded,
    'forest' => Icons.forest_rounded,
    'workspace_premium' => Icons.workspace_premium_rounded,
    'local_fire_department' => Icons.local_fire_department_rounded,
    'whatshot' => Icons.whatshot_rounded,
    _ => Icons.eco_rounded,
  };
}

class GqTheme {
  GqTheme._();

  static TextStyle mono({
    double fontSize = 13,
    FontWeight fontWeight = FontWeight.w600,
    Color color = GqColors.ink,
  }) => GoogleFonts.jetBrainsMono(
    fontSize: fontSize,
    fontWeight: fontWeight,
    color: color,
  );

  static TextStyle display({
    double fontSize = 36,
    FontWeight fontWeight = FontWeight.w800,
    Color color = GqColors.ink,
    double height = 1.12,
    double letterSpacing = -0.8,
  }) => GoogleFonts.outfit(
    fontSize: fontSize,
    fontWeight: fontWeight,
    color: color,
    height: height,
    letterSpacing: letterSpacing,
  );

  static ThemeData light() {
    final baseText = GoogleFonts.dmSansTextTheme();
    final scheme = ColorScheme.fromSeed(
      seedColor: GqColors.emerald,
      primary: GqColors.emerald,
      secondary: GqColors.forestMid,
      surface: GqColors.surface,
      onSurface: GqColors.ink,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: GqColors.paper,
      textTheme: baseText.copyWith(
        displayLarge: GoogleFonts.outfit(
          fontSize: 48,
          fontWeight: FontWeight.w800,
          color: GqColors.ink,
          letterSpacing: -1.2,
          height: 1.08,
        ),
        headlineLarge: GoogleFonts.outfit(
          fontSize: 32,
          fontWeight: FontWeight.w800,
          color: GqColors.ink,
          letterSpacing: -0.6,
        ),
        headlineMedium: GoogleFonts.outfit(
          fontSize: 24,
          fontWeight: FontWeight.w700,
          color: GqColors.ink,
          letterSpacing: -0.4,
        ),
        titleLarge: GoogleFonts.outfit(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: GqColors.ink,
        ),
        titleMedium: GoogleFonts.dmSans(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: GqColors.ink,
        ),
        bodyMedium: GoogleFonts.dmSans(
          fontSize: 14,
          color: GqColors.inkMuted,
          height: 1.5,
        ),
        bodySmall: GoogleFonts.dmSans(
          fontSize: 12,
          color: GqColors.inkSubtle,
        ),
      ),
      cardTheme: CardThemeData(
        color: GqColors.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: GqColors.border),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: GqColors.emerald,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: GoogleFonts.dmSans(
            fontSize: 14,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: GqColors.forestDeep,
          side: const BorderSide(color: GqColors.border, width: 1.2),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: GoogleFonts.dmSans(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: GqColors.surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 12,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: GqColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: GqColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: GqColors.emerald, width: 1.8),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: GqColors.border,
        thickness: 1,
      ),
    );
  }
}
