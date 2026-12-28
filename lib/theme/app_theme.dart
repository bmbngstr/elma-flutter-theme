// Tema aplikasi ELMA: gaya soft 3D.
//
// Pakai di MaterialApp:  theme: AppTheme.light
// Jangan menulis kode warna langsung di halaman. Ambil dari ElmaColors,
// ElmaGradients, ElmaShadows, ElmaRadius, dan ElmaSpacing.

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Warna merek dan warna pendukung.
abstract final class ElmaColors {
  // Merek
  static const Color green = Color(0xFF1F5E4C);
  static const Color yellow = Color(0xFFF2C14E);
  static const Color cream = Color(0xFFFBFCF7);

  /// Hanya untuk hati pada logo dan hal yang berkaitan dengan krisis.
  static const Color red = Color(0xFFE5484D);

  // Teks
  static const Color ink = Color(0xFF123A30);
  static const Color textSecondary = Color(0xFF5E7068);
  static const Color onGreenSecondary = Color(0xFFCFE5DB);

  // Permukaan
  static const Color background = Color(0xFFF6F7F2);
  static const Color crisisBackground = Color(0xFFFBF6F1);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color border = Color(0xFFDCE5DF);
  static const Color divider = Color(0xFFEEF1EC);
  static const Color track = Color(0xFFE1E7E2);

  // Warna lembut untuk label dan pita, berpasangan dengan warna teksnya
  static const Color greenSoft = Color(0xFFE3EFEA);
  static const Color yellowSoft = Color(0xFFFCEFD2);
  static const Color onYellowSoft = Color(0xFF6B4C08);
  static const Color yellowIcon = Color(0xFF8A6410);
  static const Color redSoft = Color(0xFFFDECEC);
  static const Color onRedSoft = Color(0xFF8F1F24);
  static const Color redIcon = Color(0xFFB42329);
  static const Color neutralSoft = Color(0xFFEEF1EC);

  // Status
  static const Color success = Color(0xFF2B7A57);
  static const Color indicator = Color(0xFFC58A12);
}

/// Gradasi soft 3D. Selalu dari terang (atas) ke gelap (bawah).
abstract final class ElmaGradients {
  static const LinearGradient page = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFF8F9F4), Color(0xFFEEF2EC)],
  );

  static const LinearGradient card = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFFFFFFF), Color(0xFFF9FAF7)],
  );

  static const LinearGradient hero = LinearGradient(
    begin: Alignment(-0.3, -1),
    end: Alignment(0.3, 1),
    colors: [Color(0xFF2C7D62), Color(0xFF1F5E4C), Color(0xFF194D3F)],
    stops: [0, 0.55, 1],
  );

  static const LinearGradient primaryButton = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF2A7A60), Color(0xFF1C5646)],
  );

  static const LinearGradient crisisButton = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFD4434B), Color(0xFFB82D35)],
  );

  static const LinearGradient greenTint = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFEDF6F1), Color(0xFFD7E9E0)],
  );

  static const LinearGradient yellowTint = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFFEF6E2), Color(0xFFF8E3B4)],
  );

  static const LinearGradient redTint = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFFEF2F2), Color(0xFFFADADB)],
  );

  static const LinearGradient yellowPill = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFF7D274), Color(0xFFEEB83C)],
  );
}

/// Bayangan lembut. spreadRadius negatif membuat bayangan hanya muncul di bawah.
abstract final class ElmaShadows {
  static const List<BoxShadow> none = [];

  static const List<BoxShadow> card = [
    BoxShadow(
      color: Color(0x38123A30),
      offset: Offset(0, 10),
      blurRadius: 24,
      spreadRadius: -12,
    ),
    BoxShadow(color: Color(0x0D123A30), offset: Offset(0, 2), blurRadius: 4),
  ];

  static const List<BoxShadow> hero = [
    BoxShadow(
      color: Color(0x991F5E4C),
      offset: Offset(0, 14),
      blurRadius: 26,
      spreadRadius: -14,
    ),
  ];

  static const List<BoxShadow> primaryButton = [
    BoxShadow(
      color: Color(0x8C1F5E4C),
      offset: Offset(0, 8),
      blurRadius: 16,
      spreadRadius: -8,
    ),
  ];

  static const List<BoxShadow> crisisButton = [
    BoxShadow(
      color: Color(0x99B82D35),
      offset: Offset(0, 10),
      blurRadius: 20,
      spreadRadius: -10,
    ),
  ];

  static const List<BoxShadow> softButton = [
    BoxShadow(
      color: Color(0x40123A30),
      offset: Offset(0, 4),
      blurRadius: 10,
      spreadRadius: -6,
    ),
  ];

  static const List<BoxShadow> bottomNav = [
    BoxShadow(
      color: Color(0x24123A30),
      offset: Offset(0, -6),
      blurRadius: 24,
      spreadRadius: -8,
    ),
  ];
}

abstract final class ElmaRadius {
  static const double field = 14;
  static const double tile = 14;
  static const double button = 18;
  static const double card = 20;
  static const double hero = 24;
  static const double question = 28;
  static const double pill = 999;
}

abstract final class ElmaSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 14;
  static const double lg = 20;
  static const double xl = 28;

  /// Jarak isi halaman dari tepi kiri dan kanan layar.
  static const EdgeInsets page = EdgeInsets.symmetric(horizontal: lg);
}

abstract final class AppTheme {
  static const String fontFamily = 'DMSans';

  static const TextTheme _text = TextTheme(
    // Judul onboarding dan layar krisis
    headlineLarge: TextStyle(
        fontSize: 28, height: 1.2, fontWeight: FontWeight.w700, letterSpacing: -0.5, color: ElmaColors.ink),
    // Pertanyaan skrining dan judul kartu hijau
    headlineMedium: TextStyle(
        fontSize: 26, height: 1.3, fontWeight: FontWeight.w700, letterSpacing: -0.4, color: ElmaColors.ink),
    // Sapaan beranda, angka ringkas
    headlineSmall: TextStyle(
        fontSize: 22, height: 1.25, fontWeight: FontWeight.w700, letterSpacing: -0.4, color: ElmaColors.ink),
    // Judul di bilah atas
    titleLarge: TextStyle(fontSize: 18, height: 1.3, fontWeight: FontWeight.w700, color: ElmaColors.ink),
    // Judul kartu
    titleMedium: TextStyle(fontSize: 15, height: 1.35, fontWeight: FontWeight.w700, color: ElmaColors.ink),
    titleSmall: TextStyle(fontSize: 14, height: 1.35, fontWeight: FontWeight.w700, color: ElmaColors.ink),
    // Isi
    bodyLarge: TextStyle(fontSize: 15, height: 1.55, fontWeight: FontWeight.w400, color: ElmaColors.ink),
    bodyMedium: TextStyle(fontSize: 14, height: 1.45, fontWeight: FontWeight.w400, color: ElmaColors.ink),
    // Keterangan
    bodySmall: TextStyle(fontSize: 13, height: 1.45, fontWeight: FontWeight.w400, color: ElmaColors.textSecondary),
    // Tombol
    labelLarge: TextStyle(fontSize: 16, height: 1.25, fontWeight: FontWeight.w700, color: ElmaColors.ink),
    // Filter dan navigasi
    labelMedium: TextStyle(fontSize: 13, height: 1.25, fontWeight: FontWeight.w500, color: ElmaColors.ink),
    // Label kecil
    labelSmall: TextStyle(
        fontSize: 11, height: 1.3, fontWeight: FontWeight.w700, letterSpacing: 0, color: ElmaColors.textSecondary),
  );

  static OutlineInputBorder _border(Color color, [double width = 1]) => OutlineInputBorder(
        borderRadius: BorderRadius.circular(ElmaRadius.field),
        borderSide: BorderSide(color: color, width: width),
      );

  static final ThemeData light = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    fontFamily: fontFamily,
    textTheme: _text,
    scaffoldBackgroundColor: ElmaColors.background,
    colorScheme: ColorScheme.fromSeed(
      seedColor: ElmaColors.green,
      primary: ElmaColors.green,
      onPrimary: Colors.white,
      secondary: ElmaColors.yellow,
      onSecondary: ElmaColors.ink,
      error: ElmaColors.redIcon,
      onError: Colors.white,
      surface: ElmaColors.surface,
      onSurface: ElmaColors.ink,
      outline: ElmaColors.border,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      foregroundColor: ElmaColors.ink,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      systemOverlayStyle: SystemUiOverlayStyle.dark,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: ElmaColors.surface,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      hintStyle: const TextStyle(fontSize: 15, color: ElmaColors.textSecondary),
      prefixIconColor: ElmaColors.textSecondary,
      suffixIconColor: ElmaColors.textSecondary,
      border: _border(ElmaColors.border),
      enabledBorder: _border(ElmaColors.border),
      focusedBorder: _border(ElmaColors.green, 2),
      errorBorder: _border(ElmaColors.redIcon),
      focusedErrorBorder: _border(ElmaColors.redIcon, 2),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: ElmaColors.green,
        minimumSize: const Size(44, 44),
        textStyle: const TextStyle(fontFamily: fontFamily, fontSize: 15, fontWeight: FontWeight.w700),
      ),
    ),
    checkboxTheme: CheckboxThemeData(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
    ),
    dividerTheme: const DividerThemeData(color: ElmaColors.divider, thickness: 1, space: 1),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: ElmaColors.surface,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(ElmaRadius.question)),
      ),
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: ElmaColors.ink,
      contentTextStyle: const TextStyle(fontFamily: fontFamily, fontSize: 14, color: Colors.white),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(ElmaRadius.field)),
    ),
  );
}
