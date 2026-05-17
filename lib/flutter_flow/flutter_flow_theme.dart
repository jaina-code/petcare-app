// ignore_for_file: overridden_fields, annotate_overrides
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

const kThemeModeKey = '__theme_mode__';
SharedPreferences? _prefs;

abstract class FlutterFlowTheme {
  static Future initialize() async =>
      _prefs = await SharedPreferences.getInstance();

  static ThemeMode get themeMode {
    final darkMode = _prefs?.getBool(kThemeModeKey);
    return darkMode == null
        ? ThemeMode.system
        : darkMode ? ThemeMode.dark : ThemeMode.light;
  }

  static void saveThemeMode(ThemeMode mode) => mode == ThemeMode.system
      ? _prefs?.remove(kThemeModeKey)
      : _prefs?.setBool(kThemeModeKey, mode == ThemeMode.dark);

  static FlutterFlowTheme of(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? DarkModeTheme()
        : LightModeTheme();
  }

  // PetCare primary colors
  late Color primary;
  late Color secondary;
  late Color tertiary;
  late Color alternate;
  late Color primaryText;
  late Color secondaryText;
  late Color primaryBackground;
  late Color secondaryBackground;
  late Color accent1;
  late Color accent2;
  late Color accent3;
  late Color accent4;
  late Color success;
  late Color warning;
  late Color error;
  late Color info;

  // PetCare custom colors
  Color get sosColor => const Color(0xFFD32F2F);
  Color get cardColor => Colors.white;
  Color get borderColor => const Color(0xFFE5E7EB);

  String get displaySmallFamily => 'Poppins';
  TextStyle get displaySmall => GoogleFonts.getFont(
        'Poppins',
        color: primaryText,
        fontWeight: FontWeight.w700,
        fontSize: 36,
      );
  String get headlineLargeFamily => 'Poppins';
  TextStyle get headlineLarge => GoogleFonts.getFont(
        'Poppins',
        color: primaryText,
        fontWeight: FontWeight.w600,
        fontSize: 22,
      );
  String get headlineMediumFamily => 'Poppins';
  TextStyle get headlineMedium => GoogleFonts.getFont(
        'Poppins',
        color: primaryText,
        fontWeight: FontWeight.w600,
        fontSize: 18,
      );
  String get titleLargeFamily => 'Poppins';
  TextStyle get titleLarge => GoogleFonts.getFont(
        'Poppins',
        color: primaryText,
        fontWeight: FontWeight.w600,
        fontSize: 16,
      );
  String get titleMediumFamily => 'Poppins';
  TextStyle get titleMedium => GoogleFonts.getFont(
        'Poppins',
        color: Colors.white,
        fontWeight: FontWeight.w500,
        fontSize: 16,
      );
  String get titleSmallFamily => 'Poppins';
  TextStyle get titleSmall => GoogleFonts.getFont(
        'Poppins',
        color: Colors.white,
        fontWeight: FontWeight.w500,
        fontSize: 14,
      );
  String get labelLargeFamily => 'Poppins';
  TextStyle get labelLarge => GoogleFonts.getFont(
        'Poppins',
        color: secondaryText,
        fontWeight: FontWeight.w500,
        fontSize: 14,
      );
  String get labelMediumFamily => 'Poppins';
  TextStyle get labelMedium => GoogleFonts.getFont(
        'Poppins',
        color: secondaryText,
        fontWeight: FontWeight.w500,
        fontSize: 12,
      );
  String get bodyLargeFamily => 'Poppins';
  TextStyle get bodyLarge => GoogleFonts.getFont(
        'Poppins',
        color: primaryText,
        fontWeight: FontWeight.w400,
        fontSize: 16,
      );
  String get bodyMediumFamily => 'Poppins';
  TextStyle get bodyMedium => GoogleFonts.getFont(
        'Poppins',
        color: primaryText,
        fontWeight: FontWeight.w400,
        fontSize: 14,
      );
  String get bodySmallFamily => 'Poppins';
  TextStyle get bodySmall => GoogleFonts.getFont(
        'Poppins',
        color: secondaryText,
        fontWeight: FontWeight.w400,
        fontSize: 12,
      );
}

class LightModeTheme extends FlutterFlowTheme {
  @Deprecated('Use primary instead') Color get primaryColor => primary;
  @Deprecated('Use secondary instead') Color get secondaryColor => secondary;
  @Deprecated('Use tertiary instead') Color get tertiaryColor => tertiary;

  late Color primary = const Color(0xFF1565C0);
  late Color secondary = const Color(0xFF1E88E5);
  late Color tertiary = const Color(0xFF42A5F5);
  late Color alternate = const Color(0xFFE5E7EB);
  late Color primaryText = const Color(0xFF1A1A2E);
  late Color secondaryText = const Color(0xFF6B7280);
  late Color primaryBackground = const Color(0xFFF5F7FA);
  late Color secondaryBackground = const Color(0xFFFFFFFF);
  late Color accent1 = const Color(0xFF22C55E);
  late Color accent2 = const Color(0xFFF59E0B);
  late Color accent3 = const Color(0xFFEF4444);
  late Color accent4 = const Color(0xFF8B5CF6);
  late Color success = const Color(0xFF22C55E);
  late Color warning = const Color(0xFFF59E0B);
  late Color error = const Color(0xFFD32F2F);
  late Color info = const Color(0xFF1565C0);
}

class DarkModeTheme extends FlutterFlowTheme {
  @Deprecated('Use primary instead') Color get primaryColor => primary;
  @Deprecated('Use secondary instead') Color get secondaryColor => secondary;
  @Deprecated('Use tertiary instead') Color get tertiaryColor => tertiary;

  late Color primary = const Color(0xFF1E88E5);
  late Color secondary = const Color(0xFF42A5F5);
  late Color tertiary = const Color(0xFF90CAF9);
  late Color alternate = const Color(0xFF374151);
  late Color primaryText = const Color(0xFFFFFFFF);
  late Color secondaryText = const Color(0xFF9CA3AF);
  late Color primaryBackground = const Color(0xFF111827);
  late Color secondaryBackground = const Color(0xFF1F2937);
  late Color accent1 = const Color(0xFF34D399);
  late Color accent2 = const Color(0xFFFBBF24);
  late Color accent3 = const Color(0xFFF87171);
  late Color accent4 = const Color(0xFFA78BFA);
  late Color success = const Color(0xFF34D399);
  late Color warning = const Color(0xFFFBBF24);
  late Color error = const Color(0xFFF87171);
  late Color info = const Color(0xFF60A5FA);
}

extension TextStyleHelper on TextStyle {
  TextStyle override({
    String? fontFamily,
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
    double? letterSpacing,
    FontStyle? fontStyle,
    bool useGoogleFonts = true,
    TextDecoration? decoration,
    double? lineHeight,
    List<Shadow>? shadows,
  }) =>
      useGoogleFonts
          ? GoogleFonts.getFont(
              fontFamily ?? 'Poppins',
              color: color ?? this.color,
              fontSize: fontSize ?? this.fontSize,
              letterSpacing: letterSpacing ?? this.letterSpacing,
              fontWeight: fontWeight ?? this.fontWeight,
              fontStyle: fontStyle ?? this.fontStyle,
              decoration: decoration,
              height: lineHeight,
              shadows: shadows,
            )
          : copyWith(
              fontFamily: fontFamily,
              color: color,
              fontSize: fontSize,
              letterSpacing: letterSpacing,
              fontWeight: fontWeight,
              fontStyle: fontStyle,
              decoration: decoration,
              height: lineHeight,
              shadows: shadows,
            );
}

// Dummy class for compatibility
class FFDesignTokens {
  FFDesignTokens(this._theme);
  final FlutterFlowTheme _theme;
}

extension FFThemeExtension on FlutterFlowTheme {
  FFDesignTokens get designToken => FFDesignTokens(this);
}
