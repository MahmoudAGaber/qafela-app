import 'package:flutter/material.dart';

import 'color_manager.dart';
import 'font_manager.dart';

TextStyle _getTextStyle(
    double fontSize, Color color, FontWeight fontWeight, double? height) {
  return TextStyle(
      fontSize: fontSize,
      color: color,
      fontWeight: fontWeight,
      height: height,
      fontFamily: FontConstants.fontFamily);
}

TextStyle getExtraLightStyle(
    {double fontSize = 12,
    Color color = ColorManager.primaryDark,
    double? height}) {
  return _getTextStyle(fontSize, color, FontWeightManager.extralight, height);
}

TextStyle getLightStyle(
    {double fontSize = 12,
    Color color = ColorManager.primaryDark,
    double? height}) {
  return _getTextStyle(fontSize, color, FontWeightManager.light, height);
}

TextStyle getRegularStyle(
    {double fontSize = 12,
    Color color = ColorManager.primaryDark,
    double? height}) {
  return _getTextStyle(fontSize, color, FontWeightManager.regular, height);
}

TextStyle getMediumStyle(
    {double fontSize = 12,
    Color color = ColorManager.primaryDark,
    double? height}) {
  return _getTextStyle(fontSize, color, FontWeightManager.medium, height);
}

TextStyle getBoldStyle(
    {double fontSize = 12,
    Color color = ColorManager.primaryDark,
    double? height}) {
  return _getTextStyle(fontSize, color, FontWeightManager.bold, height);
}

TextStyle getExtraBoldStyle(
    {double fontSize = 12,
    Color color = ColorManager.primaryDark,
    double? height}) {
  return _getTextStyle(fontSize, color, FontWeightManager.extraBold, height);
}
