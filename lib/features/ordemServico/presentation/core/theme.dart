import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const primaryDark = Color(0xFF1A1F3A);
  static const primaryBlue = Color(0xFF4A5BF4);
  static const accentPurple = Color(0xFF7B68EE);
  static const accentPink = Color(0xFFE86AF0);
  static const lightGray = Color(0xFFF5F6FA);
  static const mediumGray = Color(0xFFE1E4EB);
  static const textDark = Color(0xFF1E2235);
  static const textGray = Color(0xFF6B7280);
  static const white = Color(0xFFFFFFFF);
  static const success = Color(0xFF10B981);
  static const warning = Color(0xFFF59E0B);
  static const error = Color(0xFFEF4444);
  static const cardBackground = Color(0xFFFBFBFD);
}



ThemeData get lightTheme => ThemeData(
  useMaterial3: true,
  scaffoldBackgroundColor: AppColors.lightGray,
  colorScheme: ColorScheme.light(
    primary: AppColors.primaryBlue,
    secondary: AppColors.accentPurple,
    surface: AppColors.white,
    error: AppColors.error,
  ),
  textTheme: TextTheme(
    displayLarge: GoogleFonts.poppins(fontSize: 32, fontWeight: FontWeight.bold, color: AppColors.textDark, letterSpacing: -0.5),
    displayMedium: GoogleFonts.poppins(fontSize: 28, fontWeight: FontWeight.bold, color: AppColors.textDark),
    headlineMedium: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.w600, color: AppColors.textDark),
    titleLarge: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.w600, color: AppColors.textDark),
    titleMedium: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.textDark),
    titleSmall: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textDark),
    bodyLarge: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.normal, color: AppColors.textDark),
    bodyMedium: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.normal, color: AppColors.textGray),
    bodySmall: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.normal, color: AppColors.textGray),
    labelLarge: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.textDark),
    labelMedium: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500, color: AppColors.textGray),
  ),
  appBarTheme: AppBarTheme(
    backgroundColor: Colors.transparent,
    elevation: 0,
    titleTextStyle: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.w600, color: AppColors.textDark),
    iconTheme: IconThemeData(color: AppColors.textDark),
  ),
);

ThemeData get darkTheme => lightTheme;


/// Intensidade das sombras do app.
enum ShadowMode {
  /// Sombras originais do layout.
  full,

  /// Meio-termo: mantém a profundidade, mas com blur pequeno (o custo de
  /// desenho cresce com o raio do blur).
  light,

  /// Sem sombras (só bordas e cores).
  none,
}

/// Ponto único das sombras do app. Sombras com blur são caras de desenhar
/// (raster) em GPU fraca. O padrão é `light` (meio-termo validado em aparelho
/// fraco); para comparar, use `--dart-define=SHADOWS=full|light|none`
/// (`--dart-define=NO_SHADOWS=true` equivale a `none`).
class AppShadows {
  AppShadows._();

  static const String _flag = String.fromEnvironment('SHADOWS');
  static const bool _legacyOff = bool.fromEnvironment('NO_SHADOWS');

  static const ShadowMode mode = (_legacyOff || _flag == 'none')
      ? ShadowMode.none
      : (_flag == 'full' ? ShadowMode.full : ShadowMode.light);

  static const bool enabled = mode != ShadowMode.none;

  /// Versão leve de uma sombra: blur curto, deslocamento menor e um pouco
  /// mais de opacidade para a borda da sombra continuar perceptível.
  @visibleForTesting
  static BoxShadow lighten(BoxShadow s) {
    return BoxShadow(
      color: s.color.withValues(alpha: (s.color.a * 1.6).clamp(0.0, 1.0)),
      blurRadius: (s.blurRadius * 0.3).clamp(2.0, 5.0),
      offset: s.offset * 0.4,
    );
  }

  /// Lista de sombras de um `BoxDecoration` conforme o modo.
  static List<BoxShadow> of(List<BoxShadow> shadows) {
    switch (mode) {
      case ShadowMode.full:
        return shadows;
      case ShadowMode.light:
        return shadows.map(lighten).toList(growable: false);
      case ShadowMode.none:
        return const <BoxShadow>[];
    }
  }

  /// Elevação de `Card`/`Material` conforme o modo.
  static double elevation(double value) {
    switch (mode) {
      case ShadowMode.full:
        return value;
      case ShadowMode.light:
        return value > 1 ? 1 : value;
      case ShadowMode.none:
        return 0;
    }
  }
}
