import 'package:flutter/material.dart';

import 'color_manager.dart';
import 'font_manager.dart';
import 'style_manager.dart';
import 'values_manager.dart';

ThemeData getApplicationTheme() {
  return getDarkTheme();
}

ThemeData getLightTheme() {
  return ThemeData(
    useMaterial3: false,
    brightness: Brightness.light,
    primaryColor: ColorManager.primary,
    scaffoldBackgroundColor: ColorManager.scaffoldBackgroundLight,
    fontFamily: FontConstants.fontFamily,
    radioTheme: RadioThemeData(
      fillColor: WidgetStateColor.resolveWith((states) => ColorManager.primary),
    ),
    appBarTheme: _appBarThemeLight(),
    iconTheme: IconThemeData(color: ColorManager.textPrimaryLight), // Dark icons for light theme
    inputDecorationTheme: _inputDecorationThemeLight(),
    elevatedButtonTheme: _elevatedButtonThemeLight(),
    textTheme: _textThemeLight(),
    cardTheme: _cardThemeLight(),
    colorScheme: _colorSchemeLight(),
  );
}

ThemeData getDarkTheme() {
  return ThemeData(
    useMaterial3: false,
    brightness: Brightness.dark,
    primaryColor: ColorManager.primary,
    scaffoldBackgroundColor: ColorManager.scaffoldBackground,
    fontFamily: FontConstants.fontFamily,
    radioTheme: RadioThemeData(
      fillColor: WidgetStateColor.resolveWith((states) => ColorManager.primary),
    ),
    appBarTheme: _appBarThemeDark(),
    iconTheme: const IconThemeData(color: ColorManager.white),
    inputDecorationTheme: _inputDecorationThemeDark(),
    elevatedButtonTheme: _elevatedButtonTheme(),
    textTheme: _textThemeDark(),
    cardTheme: _cardThemeDark(),
    colorScheme: _colorSchemeDark(),
  );
}

InputDecorationTheme _inputDecorationThemeLight() {
  return InputDecorationTheme(
    hintStyle: getRegularStyle(
      color: ColorManager.textSecondaryLight.withValues(alpha: 0.7), // Softer hint color
      fontSize: FontSize.s15,
    ),
    labelStyle: getLightStyle(
      color: ColorManager.textPrimaryLight,
      fontSize: FontSize.s14,
    ),
    contentPadding: EdgeInsets.fromLTRB(
        AppWidth.s16, AppHeight.s12, AppWidth.s16, AppHeight.s12),
    fillColor: ColorManager.cardBackgroundLight,
    isDense: true,
    filled: true,
    constraints: BoxConstraints(minHeight: AppHeight.s46),
    focusedBorder: getOutlineInputBorder(color: ColorManager.primary, width: 1.5),
    disabledBorder: getOutlineInputBorder(color: ColorManager.borderColor),
    enabledBorder: getOutlineInputBorder(color: ColorManager.borderColor),
    errorBorder: getOutlineInputBorder(color: ColorManager.error),
    focusedErrorBorder: getOutlineInputBorder(color: ColorManager.error, width: 1.5),
  );
}

InputDecorationTheme _inputDecorationThemeDark() {
  return InputDecorationTheme(
    hintStyle: getRegularStyle(
      color: ColorManager.white,
      fontSize: FontSize.s15,
    ),
    labelStyle: getLightStyle(
      color: ColorManager.white,
      fontSize: FontSize.s14,
    ),
    contentPadding: EdgeInsets.fromLTRB(
        AppWidth.s16, AppHeight.s12, AppWidth.s16, AppHeight.s12),
    fillColor: ColorManager.black,
    isDense: true,
    filled: true,
    constraints: BoxConstraints(minHeight: AppHeight.s46),
    focusedBorder: getOutlineInputBorder(color: ColorManager.white),
    disabledBorder: getOutlineInputBorder(color: ColorManager.white),
    enabledBorder: getOutlineInputBorder(color: ColorManager.white),
    errorBorder: getOutlineInputBorder(color: ColorManager.white),
    focusedErrorBorder: getOutlineInputBorder(color: ColorManager.white),
  );
}

OutlineInputBorder getOutlineInputBorder({Color? color, double? width}) {
  return OutlineInputBorder(
    borderRadius: BorderRadius.circular(AppRadius.s10),
    borderSide: BorderSide(
      color: color ?? ColorManager.black,
      width: width ?? AppSize.s05,
    ),
  );
}

BoxShadow getPrimayBoxShadow() {
  return BoxShadow(
    color: ColorManager.black.withOpacity(
      0.07,
    ),
    blurRadius: AppRadius.s10,
    spreadRadius: AppRadius.s1,
    offset: const Offset(0, 0),
  );
}

TextTheme _textThemeLight() {
  // Using darker colors for better readability in light mode
  // textPrimaryLight is now very dark (#2C1810) for excellent contrast
  // textSecondaryLight is darker brown (#5D4037) for good secondary text contrast
  return TextTheme(
      displayMedium: getMediumStyle(fontSize: FontSize.s36, color: ColorManager.textPrimaryLight),
      displaySmall: getRegularStyle(fontSize: FontSize.s24, color: ColorManager.textPrimaryLight),
      //Headline
      headlineLarge: getBoldStyle(fontSize: FontSize.s18, color: ColorManager.textPrimaryLight),
      headlineMedium: getMediumStyle(fontSize: FontSize.s18, color: ColorManager.textPrimaryLight),
      headlineSmall: getRegularStyle(fontSize: FontSize.s18, color: ColorManager.textPrimaryLight),
      //Title
      titleLarge: getBoldStyle(fontSize: FontSize.s16, color: ColorManager.textPrimaryLight),
      titleMedium: getMediumStyle(fontSize: FontSize.s16, color: ColorManager.textPrimaryLight),
      titleSmall: getRegularStyle(fontSize: FontSize.s16, color: ColorManager.textPrimaryLight),
      //label
      labelLarge: getBoldStyle(fontSize: FontSize.s14, color: ColorManager.textPrimaryLight),
      labelMedium: getMediumStyle(fontSize: FontSize.s14, color: ColorManager.textPrimaryLight),
      labelSmall: getRegularStyle(fontSize: FontSize.s14, color: ColorManager.textSecondaryLight),
      bodyLarge: getBoldStyle(fontSize: FontSize.s12, color: ColorManager.textPrimaryLight),
      bodyMedium: getRegularStyle(fontSize: FontSize.s12, color: ColorManager.textPrimaryLight),
      bodySmall: getMediumStyle(fontSize: FontSize.s8, color: ColorManager.textSecondaryLight));
}

TextTheme _textThemeDark() {
  return TextTheme(
      displayMedium: getMediumStyle(fontSize: FontSize.s36, color: ColorManager.white),
      displaySmall: getRegularStyle(fontSize: FontSize.s24, color: ColorManager.white),
      headlineLarge: getBoldStyle(fontSize: FontSize.s18, color: ColorManager.white),
      headlineMedium: getMediumStyle(fontSize: FontSize.s18, color: ColorManager.white),
      headlineSmall: getRegularStyle(fontSize: FontSize.s18, color: ColorManager.white),
      titleLarge: getBoldStyle(fontSize: FontSize.s16, color: ColorManager.white),
      titleMedium: getMediumStyle(fontSize: FontSize.s16, color: ColorManager.white),
      titleSmall: getRegularStyle(fontSize: FontSize.s16, color: ColorManager.white),
      labelLarge: getBoldStyle(fontSize: FontSize.s14, color: ColorManager.white),
      labelMedium: getMediumStyle(fontSize: FontSize.s14, color: ColorManager.white),
      labelSmall: getRegularStyle(fontSize: FontSize.s14, color: ColorManager.white),
      bodyLarge: getBoldStyle(fontSize: FontSize.s12, color: ColorManager.white),
      bodyMedium: getRegularStyle(fontSize: FontSize.s12, color: ColorManager.white),
      bodySmall: getMediumStyle(fontSize: FontSize.s8, color: ColorManager.white));
}

ElevatedButtonThemeData _elevatedButtonTheme() {
  return ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      textStyle: getExtraBoldStyle(
          color: ColorManager.primaryDark, fontSize: FontSize.s18),
      backgroundColor: ColorManager.primary,
      foregroundColor: ColorManager.primaryDark,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.s8),
      ),
    ),
  );
}

AppBarTheme _appBarThemeLight() {
  return AppBarTheme(
    elevation: 2,
    backgroundColor: ColorManager.appBarBackgroundLight,
    actionsIconTheme: const IconThemeData(
      color: ColorManager.white,
    ),
    titleTextStyle: TextStyle(
        fontSize: FontSize.s18,
        fontFamily: FontConstants.fontFamily,
        fontWeight: FontWeight.w600,
        color: ColorManager.white,
        letterSpacing: 0.5),
    iconTheme: const IconThemeData(
      color: ColorManager.white,
    ),
  );
}

AppBarTheme _appBarThemeDark() {
  return AppBarTheme(
    elevation: 1,
    backgroundColor: ColorManager.scaffoldBackground, // Use scaffold background
    actionsIconTheme: const IconThemeData(
      color: ColorManager.white,
    ),
    titleTextStyle: TextStyle(
        fontSize: FontSize.s18,
        fontFamily: FontConstants.fontFamily,
        fontWeight: FontWeight.w500,
        color: ColorManager.white,
        letterSpacing: 0.5),
    iconTheme: const IconThemeData(
      color: ColorManager.primary,
    ),
  );
}

// Card Theme for light theme
CardThemeData _cardThemeLight() {
  return CardThemeData(
    color: ColorManager.cardBackgroundLight,
    elevation: 3,
    shadowColor: ColorManager.shadowColor.withValues(alpha: 0.15),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppRadius.s20),
    ),
  );
}

// Card Theme for dark theme
CardThemeData _cardThemeDark() {
  return CardThemeData(
    color: ColorManager.secondaryDark,
    elevation: 4,
    shadowColor: ColorManager.shadowDark,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppRadius.s20),
    ),
  );
}

// Color Scheme for light theme - Improved for better readability
ColorScheme _colorSchemeLight() {
  return ColorScheme(
    brightness: Brightness.light,
    primary: ColorManager.primary,
    onPrimary: ColorManager.white,
    secondary: ColorManager.secondary,
    onSecondary: ColorManager.white,
    tertiary: ColorManager.primaryLight,
    onTertiary: ColorManager.textPrimaryLight,
    error: ColorManager.error,
    onError: ColorManager.white,
    surface: ColorManager.cardBackgroundLight, // White cards
    onSurface: ColorManager.textPrimaryLight, // Very dark brown for excellent readability
    background: ColorManager.scaffoldBackgroundLight, // Soft beige background
    onBackground: ColorManager.textPrimaryLight, // Very dark text on background
    surfaceVariant: ColorManager.surfaceLight, // Softer surface variant
    onSurfaceVariant: ColorManager.textSecondaryLight, // Darker brown for secondary text
  );
}

// Color Scheme for dark theme
ColorScheme _colorSchemeDark() {
  return ColorScheme(
    brightness: Brightness.dark,
    primary: ColorManager.primary,
    onPrimary: ColorManager.white,
    secondary: ColorManager.secondaryDark,
    onSecondary: ColorManager.white,
    tertiary: ColorManager.primaryLight,
    onTertiary: ColorManager.secondaryDark,
    error: ColorManager.error,
    onError: ColorManager.white,
    surface: ColorManager.secondaryDark,
    onSurface: ColorManager.white,
    background: ColorManager.scaffoldBackground,
    onBackground: ColorManager.white,
    surfaceVariant: ColorManager.primaryLight,
    onSurfaceVariant: ColorManager.textPrimary,
  );
}

// Elevated Button Theme for light theme
ElevatedButtonThemeData _elevatedButtonThemeLight() {
  return ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      textStyle: getExtraBoldStyle(
          color: ColorManager.white, fontSize: FontSize.s18),
      backgroundColor: ColorManager.primary,
      foregroundColor: ColorManager.white,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.s8),
      ),
    ),
  );
}
