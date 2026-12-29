// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:yugmora1_client/yugmora1_client.dart';

/// GreenQuest AI global visual design tokens — unified across the landing page
/// and every internal screen:
/// - Forest Green: `#14532D`
/// - Fresh Green: `#22C55E`
/// - Lime Green: `#A3E635`
/// - Off White: `#F8FAF7`
/// - Dark Green: `#163326`
/// - White: `#FFFFFF`
/// - Soft Green: `#DCFCE7`
class GqColors {
  GqColors._();

  static const Color forestDeep = Color(0xFF163326); // Dark Green
  static const Color forestMid = Color(0xFF14532D); // Forest Green
  static const Color forestSoft = Color(0xFF166534);
  static const Color emerald = Color(0xFF15803D);
  static const Color emeraldBright = Color(0xFF22C55E); // Fresh Green
  static const Color sproutLime = Color(0xFFA3E635); // Lime Green
  static const Color mintWash = Color(0xFFDCFCE7); // Soft Green
  static const Color mintBorder = Color(0xFF86EFAC);

  static const Color paper = Color(0xFFF8FAF7); // Off White
  static const Color surface = Color(0xFFFFFFFF); // White
  static const Color surfaceAlt = Color(0xFFEEF5EE);
  static const Color border = Color(0xFFD6E4D8);
  static const Color ink = Color(0xFF163326); // Dark Green
  static const Color inkMuted = Color(0xFF476256);
  static const Color inkSubtle = Color(0xFF6B8579);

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
    ChallengeDifficulty.easy => forestMid,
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
    SubmissionStatus.aiVerified => forestMid,
    SubmissionStatus.approved => forestMid,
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
      seedColor: GqColors.emeraldBright,
      primary: GqColors.forestMid,
      secondary: GqColors.emeraldBright,
      surface: GqColors.surface,
      onSurface: GqColors.ink,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: GqColors.paper,
      splashColor: GqColors.emeraldBright.withValues(alpha: 0.14),
      highlightColor: GqColors.mintWash.withValues(alpha: 0.5),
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
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: GqColors.border),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: GqColors.surface,
        elevation: 16,
        shadowColor: GqColors.forestDeep.withValues(alpha: 0.16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: GqColors.forestDeep,
        contentTextStyle: GoogleFonts.dmSans(
          color: Colors.white,
          fontSize: 13.5,
          fontWeight: FontWeight.w600,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style:
            ElevatedButton.styleFrom(
              backgroundColor: GqColors.forestMid,
              foregroundColor: Colors.white,
              elevation: 0,
              shadowColor: GqColors.emeraldBright.withValues(alpha: 0.35),
              padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              textStyle: GoogleFonts.dmSans(
                fontSize: 14,
                fontWeight: FontWeight.w700,
              ),
            ).copyWith(
              overlayColor: WidgetStateProperty.resolveWith((states) {
                if (states.contains(WidgetState.hovered)) {
                  return GqColors.emeraldBright.withValues(alpha: 0.18);
                }
                if (states.contains(WidgetState.pressed)) {
                  return GqColors.sproutLime.withValues(alpha: 0.24);
                }
                return null;
              }),
              elevation: WidgetStateProperty.resolveWith((states) {
                if (states.contains(WidgetState.hovered)) return 5;
                return 0;
              }),
            ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style:
            OutlinedButton.styleFrom(
              foregroundColor: GqColors.forestDeep,
              side: const BorderSide(color: GqColors.border, width: 1.2),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              textStyle: GoogleFonts.dmSans(
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ).copyWith(
              side: WidgetStateProperty.resolveWith((states) {
                if (states.contains(WidgetState.hovered)) {
                  return const BorderSide(
                    color: GqColors.emeraldBright,
                    width: 1.4,
                  );
                }
                return const BorderSide(color: GqColors.border, width: 1.2);
              }),
            ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: GqColors.forestMid,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          textStyle: GoogleFonts.dmSans(
            fontSize: 13.5,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: ButtonStyle(
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          backgroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return GqColors.mintWash;
            }
            return GqColors.surface;
          }),
          foregroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return GqColors.forestMid;
            }
            return GqColors.inkMuted;
          }),
          side: const WidgetStatePropertyAll(
            BorderSide(color: GqColors.border),
          ),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: GqColors.surfaceAlt,
        selectedColor: GqColors.mintWash,
        side: const BorderSide(color: GqColors.border),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: GqColors.paper,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 15,
          vertical: 13,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: GqColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: GqColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(
            color: GqColors.emeraldBright,
            width: 1.8,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: GqColors.danger, width: 1.4),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: GqColors.border,
        thickness: 1,
      ),
    );
  }
}
