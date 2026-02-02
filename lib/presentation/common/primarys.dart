import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

import '../resources/color_manager.dart';
import '../resources/font_manager.dart';
import '../resources/style_manager.dart';
import '../resources/values_manager.dart';

class PrimaryElevatedBtn extends StatelessWidget {
  final Color? color;
  final String text;
  final VoidCallback function;
  final Color? textColor;
  final TextStyle? textStyle;
  final double? fontSize;
  final bool darkMode;
  final bool mediumFont;
  final bool lightFont;
  final bool isLoading;
  final double? width;
  final double? height;
  final Widget? child;

  const PrimaryElevatedBtn(
      {super.key,
      this.color,
      required this.text,
      required this.function,
      this.textColor,
      this.fontSize,
      this.darkMode = false,
      this.mediumFont = false,
      this.lightFont = false,
      this.isLoading = false,
      this.textStyle,
      this.width,
      this.height,
      this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width ?? double.infinity,
      height: height ?? AppHeight.s48,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.s10),
        boxShadow: [
          BoxShadow(
            color: ColorManager.black.withOpacity(0.15),
            spreadRadius: 0,
            blurRadius: AppRadius.s4,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: darkMode ? ColorManager.primaryDark : color,
          foregroundColor: darkMode ? ColorManager.primary : textColor,
          elevation: 0,
          textStyle: mediumFont
              ? getMediumStyle(fontSize: FontSize.s18)
              : lightFont
                  ? getMediumStyle(fontSize: FontSize.s15)
                  : textStyle,
          minimumSize: Size(width ?? double.infinity, height ?? AppHeight.s48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.s10),
          ),
        ),
        onPressed: function,
        child: isLoading
            ? LoadingAnimationWidget.staggeredDotsWave(
                color: darkMode ? ColorManager.primary : ColorManager.white,
                size: AppWidth.s40,
              )
            : child ?? Text(text),
      ),
    );
  }
}

class PrimaryTextFF extends StatelessWidget {
  final TextEditingController? controller;
  final String hint;
  final String? icon;
  final TextInputType? keyboardType;
  final bool showPassword;
  final bool isPassword;
  final VoidCallback? showPasswordFunction;
  final String? Function(String?)? validateInput;
  final Function(String?)? saveInput;
  final bool enabled;
  final bool readOnly;
  final void Function(String)? onChanged;
  final String? initialValue;
  final double? height;
  final int? maxLines;
  final int? maxLength;
  final TextDirection? textDirection;
  final TextInputAction? textAction;
  final double? bottomPadding;
  final Function()? onTap;
  final Widget? prefix;
  final Widget? suffixIcon;
  final bool isFilledColor;

  const PrimaryTextFF(
      {super.key,
        this.isFilledColor = false,
      this.controller,
      required this.hint,
      this.icon,
      this.keyboardType,
      this.showPassword = true,
      this.isPassword = false,
      this.showPasswordFunction,
      this.enabled = true,
      this.onChanged,
      this.initialValue,
      this.height,
      this.maxLines,
      this.maxLength,
      this.textDirection,
      this.textAction,
      this.validateInput,
      this.saveInput,
      this.bottomPadding,
      this.prefix,
      this.readOnly = false,
      this.onTap,
      this.suffixIcon});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: bottomPadding ?? AppHeight.s15),
      child: TextFormField(
        readOnly: readOnly,
        enabled: enabled,
        controller: controller,
        onTap: onTap,
        cursorColor: ColorManager.black,
        maxLength: maxLength,
        textDirection: textDirection,
        textInputAction: textAction ?? TextInputAction.done,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        cursorWidth: 2,
        style: height != null
            ? Theme.of(context).textTheme.titleMedium!.copyWith(height: 1)
            : Theme.of(context).textTheme.titleMedium,
        keyboardType: keyboardType ?? TextInputType.text,
        obscureText: showPassword ? false : true,
        validator: validateInput,
        onSaved: saveInput,
        onChanged: onChanged,
        initialValue: initialValue,
        maxLines: maxLines ?? 1,
        decoration: InputDecoration(
          fillColor: isFilledColor ? ColorManager.primary.withOpacity(.8) : null,
          contentPadding: icon != null
              ? EdgeInsets.symmetric(vertical: AppHeight.s15)
              : EdgeInsets.symmetric(
                  vertical: AppHeight.s15, horizontal: AppWidth.s15),
          prefix: prefix,
          prefixIcon: icon != null
              ? SvgPicture.asset(
                  icon!,
                  fit: BoxFit.scaleDown,
                  colorFilter: const ColorFilter.mode(
                      ColorManager.grey, BlendMode.srcIn),
                )
              : null,
          suffixIcon: isPassword
              ? IconButton(
                  onPressed: showPasswordFunction,
                  icon: Icon(
                    showPassword ? Icons.visibility : Icons.visibility_off,
                    color: ColorManager.black,
                  ),
                )
              : suffixIcon,
          hintText: hint,
          errorStyle: Theme.of(context)
              .textTheme
              .bodyMedium!
              .copyWith(color: ColorManager.error),
        ),
      ),
    );
  }
}
