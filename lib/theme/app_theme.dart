import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// "Kalori AI — Warm Harvest" tasarım sistemi.
/// Sıcak krem yüzeyler, güneşli amber vurgular, obsidian mürekkep tipografi.
class AppTheme {
  AppTheme._();

  // ── Marka ────────────────────────────────────────────────────────────────
  static const Color amber = Color(0xFFFDB813); // güneşli amber (dolgu, FAB, ilerleme)
  static const Color amberInk = Color(0xFF7C5800); // krem üzerinde okunabilir amber metin
  static const Color cream = Color(0xFFFFF8F2); // sayfa zemini
  static const Color creamDeep = Color(0xFFFAF7F0);
  static const Color ink = Color(0xFF141514); // obsidian: birincil metin + koyu CTA
  static const Color mint = Color(0xFF19A95D); // olumlu / taze
  static const Color mintDeep = Color(0xFF006D38);

  // ── Yüzeyler ────────────────────────────────────────────────────────────
  static const Color card = Color(0xFFFFFFFF);
  static const Color cardAlt = Color(0xFFFBF2E7);
  static const Color surfaceHigh = Color(0xFFF0E7DC);
  static const Color surfaceHighest = Color(0xFFEAE1D6);

  // ── Metin ───────────────────────────────────────────────────────────────
  static const Color textPrimary = Color(0xFF1F1B15);
  static const Color textSecondary = Color(0xFF504533);
  static const Color textMuted = Color(0xFF837560);

  // ── Çizgiler ────────────────────────────────────────────────────────────
  static const Color outline = Color(0xFFD5C4AC);
  static const Color outlineStrong = Color(0xFF837560);

  // ── Besin renkleri ──────────────────────────────────────────────────────
  static const Color proteinColor = Color(0xFF3B82F6);
  static const Color carbsColor = Color(0xFFE0A21A);
  static const Color fatColor = Color(0xFFEC4899);
  static const Color fiberColor = Color(0xFF19A95D);

  // ── Durum / skor ────────────────────────────────────────────────────────
  static const Color scoreHigh = Color(0xFF19A95D);
  static const Color scoreMid = Color(0xFFE0A21A);
  static const Color scoreLow = Color(0xFFBA1A1A);

  // ── Hareket ─────────────────────────────────────────────────────────────
  static const Duration stateChange = Duration(milliseconds: 120);
  static const Duration surfaceEnter = Duration(milliseconds: 280);
  static const Curve surfaceEnterCurve = Cubic(0.2, 0, 0, 1);
  static const Curve stateChangeCurve = Curves.easeOut;

  // ── Tipografi yardımcıları ──────────────────────────────────────────────
  static TextStyle display({
    double size = 30,
    FontWeight weight = FontWeight.w800,
    Color? color,
    double letterSpacing = -0.5,
    double? height,
  }) {
    return GoogleFonts.plusJakartaSans(
      fontSize: size,
      fontWeight: weight,
      color: color ?? textPrimary,
      letterSpacing: letterSpacing,
      height: height,
    );
  }

  static TextStyle title({
    double size = 20,
    FontWeight weight = FontWeight.w700,
    Color? color,
    double letterSpacing = -0.2,
  }) {
    return GoogleFonts.plusJakartaSans(
      fontSize: size,
      fontWeight: weight,
      color: color ?? textPrimary,
      letterSpacing: letterSpacing,
    );
  }

  static TextStyle body({
    double size = 14,
    FontWeight weight = FontWeight.w400,
    Color? color,
    double? height,
  }) {
    return GoogleFonts.inter(
      fontSize: size,
      fontWeight: weight,
      color: color ?? textSecondary,
      height: height,
    );
  }

  static TextStyle label({
    double size = 15,
    FontWeight weight = FontWeight.w600,
    Color? color,
    double letterSpacing = 0,
  }) {
    return GoogleFonts.inter(
      fontSize: size,
      fontWeight: weight,
      color: color ?? textPrimary,
      letterSpacing: letterSpacing,
    );
  }

  /// Bölüm etiketi ( küçük, harf aralıklı, sessiz ).
  static TextStyle sectionLabel({Color? color}) {
    return GoogleFonts.inter(
      fontSize: 11,
      fontWeight: FontWeight.w700,
      letterSpacing: 1.1,
      color: color ?? textMuted,
    );
  }

  // ── Tema ────────────────────────────────────────────────────────────────
  static ThemeData get lightTheme {
    final base = ThemeData(useMaterial3: true, brightness: Brightness.light);

    final scheme = base.colorScheme.copyWith(
      primary: amberInk,
      onPrimary: Colors.white,
      primaryContainer: amber,
      onPrimaryContainer: const Color(0xFF271900),
      secondary: mint,
      onSecondary: Colors.white,
      secondaryContainer: const Color(0xFFE1DFDD),
      onSecondaryContainer: const Color(0xFF1B1C1B),
      tertiary: mintDeep,
      onTertiary: Colors.white,
      tertiaryContainer: const Color(0xFF5CDC8A),
      onTertiaryContainer: const Color(0xFF00210D),
      error: scoreLow,
      onError: Colors.white,
      errorContainer: const Color(0xFFFFDAD6),
      onErrorContainer: const Color(0xFF410002),
      surface: cream,
      onSurface: textPrimary,
      surfaceContainerLowest: Colors.white,
      surfaceContainerLow: cardAlt,
      surfaceContainer: const Color(0xFFF5EDE1),
      surfaceContainerHigh: surfaceHigh,
      surfaceContainerHighest: surfaceHighest,
      onSurfaceVariant: textSecondary,
      outline: outlineStrong,
      outlineVariant: outline,
      inverseSurface: const Color(0xFF343029),
      onInverseSurface: const Color(0xFFF8EFE4),
      inversePrimary: amber,
    );

    final textTheme = GoogleFonts.interTextTheme(base.textTheme).copyWith(
      displayLarge: GoogleFonts.plusJakartaSans(
        fontSize: 40,
        fontWeight: FontWeight.w800,
        letterSpacing: -0.75,
        color: textPrimary,
      ),
      displayMedium: GoogleFonts.plusJakartaSans(
        fontSize: 34,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.5,
        color: textPrimary,
      ),
      displaySmall: GoogleFonts.plusJakartaSans(
        fontSize: 30,
        fontWeight: FontWeight.w800,
        letterSpacing: -0.5,
        color: textPrimary,
      ),
      headlineLarge: GoogleFonts.plusJakartaSans(
        fontSize: 34,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.5,
        color: textPrimary,
      ),
      headlineMedium: GoogleFonts.plusJakartaSans(
        fontSize: 24,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.25,
        color: textPrimary,
      ),
      headlineSmall: GoogleFonts.plusJakartaSans(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.2,
        color: textPrimary,
      ),
      titleLarge: GoogleFonts.plusJakartaSans(
        fontSize: 22,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.3,
        color: textPrimary,
      ),
      titleMedium: GoogleFonts.plusJakartaSans(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: textPrimary,
      ),
      titleSmall: GoogleFonts.plusJakartaSans(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: textPrimary,
      ),
      bodyLarge: GoogleFonts.inter(fontSize: 16, color: textPrimary),
      bodyMedium: GoogleFonts.inter(fontSize: 14, color: textSecondary),
      bodySmall: GoogleFonts.inter(fontSize: 12, color: textMuted),
      labelLarge: GoogleFonts.inter(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        color: textPrimary,
      ),
      labelMedium: GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.1,
        color: textSecondary,
      ),
      labelSmall: GoogleFonts.inter(
        fontSize: 11,
        fontWeight: FontWeight.w500,
        color: textMuted,
      ),
    );

    return base.copyWith(
      colorScheme: scheme,
      scaffoldBackgroundColor: cream,
      textTheme: textTheme,
      splashFactory: InkRipple.splashFactory,
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        iconTheme: const IconThemeData(color: textPrimary),
        titleTextStyle: GoogleFonts.plusJakartaSans(
          fontSize: 22,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.3,
          color: textPrimary,
        ),
      ),
      // Birincil CTA: obsidian pill (tam yuvarlak, beyaz metin)
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: ink,
          foregroundColor: Colors.white,
          elevation: 0,
          minimumSize: const Size(0, 52),
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(999),
          ),
          textStyle: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: textPrimary,
          side: const BorderSide(color: outline),
          elevation: 0,
          minimumSize: const Size(0, 48),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(999),
          ),
          textStyle: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: amberInk,
          textStyle: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600),
        ),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: amber,
        foregroundColor: ink,
        elevation: 0,
        shape: CircleBorder(),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: cardAlt,
        hintStyle: const TextStyle(color: textMuted),
        labelStyle: const TextStyle(color: textSecondary),
        floatingLabelStyle: const TextStyle(color: amberInk),
        prefixIconColor: textSecondary,
        suffixIconColor: textSecondary,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: outline),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: outline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: amber, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: scoreLow),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: scoreLow, width: 2),
        ),
      ),
      cardTheme: CardThemeData(
        color: card,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: const BorderSide(color: outline),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: cardAlt,
        side: const BorderSide(color: outline),
        labelStyle: GoogleFonts.inter(
          fontSize: 13,
          fontWeight: FontWeight.w500,
          color: textPrimary,
        ),
        selectedColor: ink,
        checkmarkColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        showCheckmark: false,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: card,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        titleTextStyle: GoogleFonts.plusJakartaSans(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: textPrimary,
        ),
        contentTextStyle: GoogleFonts.inter(
          fontSize: 14,
          color: textSecondary,
          height: 1.4,
        ),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: card,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: ink,
        contentTextStyle: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: Colors.white,
        ),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      dividerTheme: const DividerThemeData(
        color: outline,
        thickness: 1,
        space: 1,
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: amber,
        linearTrackColor: surfaceHighest,
        circularTrackColor: surfaceHighest,
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: Colors.transparent,
        selectedItemColor: amber,
        unselectedItemColor: textMuted,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),
      listTileTheme: const ListTileThemeData(
        iconColor: textSecondary,
        textColor: textPrimary,
      ),
      tabBarTheme: const TabBarThemeData(
        labelColor: textPrimary,
        unselectedLabelColor: textMuted,
        indicatorColor: amber,
      ),
    );
  }
}
