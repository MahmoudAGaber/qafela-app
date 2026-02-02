import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:octo_image/octo_image.dart';
import 'package:qafela/presentation/common/primarys.dart';
import 'package:qafela/presentation/common/shimmers.dart';
import '../../app/di.dart';
import '../../translation/locale_keys.g.dart';
import '../resources/assets_manager.dart';
import '../resources/color_manager.dart';
import 'avatar_image.dart';
import '../resources/font_manager.dart';
import '../resources/regex_manager.dart';
import '../resources/style_manager.dart';
import '../resources/values_manager.dart';
export 'cached_network_image_widget.dart';




class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final Widget? leading;
  final List<Widget>? actions;

  HomeAppBar({
    super.key,
    required this.title,
    this.leading,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: ColorManager.background,
      title: Text(
        title,
        style: Theme.of(context).textTheme.titleLarge!.copyWith(fontSize: FontSize.s18,height: 2.8),
      ),
      centerTitle: false,
      elevation: 0,
      leading: leading,
     // actionsPadding: EdgeInsets.only(left: AppWidth.s16),
      actions: actions,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}


class GenericTextFormField extends StatefulWidget {
  final TextEditingController? controller;
  final String? hintText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final void Function(String)? onSubmitted;
  final bool isPassword;
  final bool isSearch;
  final bool autoFocus;
  final EdgeInsetsGeometry? contentPadding;
  final Color? hintTextColor;
  final Color? textColor;
  final Color? backgroundColor;
  final InputBorder? border;
  final List<TextInputFormatter>? inputFormatter;


  const GenericTextFormField({
    Key? key,
    this.controller,
    this.hintText,
    this.prefixIcon,
    this.suffixIcon,
    this.keyboardType,
    this.validator,
    this.onChanged,
    this.onSubmitted,
    this.isPassword = false,
    this.isSearch = false,
    this.autoFocus = false,
    this.contentPadding,
    this.hintTextColor,
    this.textColor,
    this.backgroundColor,
    this.border,
    this.inputFormatter
  }) : super(key: key);

  @override
  _GenericTextFormFieldState createState() => _GenericTextFormFieldState();
}

class _GenericTextFormFieldState extends State<GenericTextFormField> {
  bool _showPassword = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return TextFormField(
      inputFormatters: widget.inputFormatter,
      controller: widget.controller,
      autofocus: widget.autoFocus,
      obscureText: widget.isPassword && !_showPassword,
      keyboardType: widget.keyboardType,
      cursorColor: widget.textColor ?? theme.colorScheme.primary,
      cursorWidth: 2,
      validator: widget.validator,
      onChanged: widget.onChanged,
      onFieldSubmitted: widget.onSubmitted,
      style: TextStyle(color: widget.textColor ?? theme.colorScheme.onSurface,fontSize: FontSize.s13,fontFamily: "Tajawal"),
      decoration: InputDecoration(
        hintText: widget.hintText,
        hintStyle: TextStyle(color: widget.hintTextColor ?? theme.colorScheme.onSurface.withValues(alpha: 0.5), fontSize: FontSize.s13,height: 2),
        prefixIcon: widget.prefixIcon,
        suffixIconColor: theme.colorScheme.primary,
        suffixIcon: widget.isPassword
            ? IconButton(
          icon: Icon(_showPassword ? Icons.visibility : Icons.visibility_off),
          onPressed: () {
            setState(() {
              _showPassword = !_showPassword;
            });
          },
        )
            : widget.suffixIcon,
        contentPadding: widget.contentPadding ?? const EdgeInsets.all(12),
        enabledBorder: widget.border ?? OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.s12),
          borderSide: BorderSide.none,
        ),
        border: widget.border ?? OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.s12),
          borderSide: BorderSide.none,
        ),
        filled: true,
        fillColor: widget.backgroundColor ?? (theme.cardTheme.color ?? theme.colorScheme.surface),
      ),
    );
  }
}


class GenericRowWithAction extends StatelessWidget {
  final String title;
  final TextStyle? titleStyle;
  final String actionText;
  final TextStyle? actionTextStyle;
  final Color? actionIconColor;
  final VoidCallback? onActionPressed;

  const GenericRowWithAction({
    Key? key,
    required this.title,
    this.titleStyle,
    required this.actionText,
    this.actionTextStyle,
    this.actionIconColor,
    this.onActionPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: titleStyle ?? Theme.of(context).textTheme.titleMedium),
        GestureDetector(
          onTap: onActionPressed,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                actionText,
                style: actionTextStyle ??
                    Theme.of(context).textTheme.labelSmall!.copyWith(color: ColorManager.primary,height: 1.4),
              ),
              SizedBox(width: AppWidth.s4,),
              Icon(
                Icons.arrow_forward_ios,
                size: AppSize.s12,
                color: actionIconColor ?? ColorManager.primary,
              ),
            ],
          ),
        ),
      ],
    );
  }
}


class PasswordTextField extends StatefulWidget {
  final TextEditingController? controller;
  final String? Function(String?)? validateInput;
  final dynamic Function(String?)? saveInput;
  final String hint;

  const PasswordTextField({
    super.key,
    this.controller,
    required this.hint,
    required this.validateInput,
    required this.saveInput,
  });

  @override
  State<PasswordTextField> createState() => _PasswordTextFieldState();
}


class _PasswordTextFieldState extends State<PasswordTextField> {
  bool _showPassword = false;

  @override
  Widget build(BuildContext context) {
    return PrimaryTextFF(
      controller: widget.controller,
      hint: widget.hint,
      icon: IconAssets.color,
      keyboardType: TextInputType.visiblePassword,
      isPassword: true,
      showPassword: _showPassword,
      showPasswordFunction: () {
        setState(() {
          _showPassword = !_showPassword;
        });
      },
      validateInput: widget.validateInput,
      saveInput: widget.saveInput,
      bottomPadding: 0,
    );
  }
}


class ProfileAvatarW extends StatelessWidget {
  const ProfileAvatarW({
    super.key,
    this.radius,
    this.onEdit,
    this.flag,
    this.verfied = 0,
    this.avatar = ''
  });
  final double? radius;
  final VoidCallback? onEdit;
  final String? flag;
  final int verfied;
  final String? avatar;
  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        GestureDetector(
          onTap: onEdit,
          child: Container(
            height: radius != null ? (radius! + AppSize.s10) : AppSize.s45,
            width: radius != null ? (radius! + AppSize.s10) : AppSize.s45,
            alignment: Alignment.topCenter,
            child: Container(
              height: radius ?? AppSize.s34,
              width: radius ?? AppSize.s34,
              decoration:  BoxDecoration(
                  shape: BoxShape.circle,
                  image: DecorationImage(
                    fit: BoxFit.cover,
                      image: avatar!.isNotEmpty && getAvatarImageProvider(avatar) != null
                      ? getAvatarImageProvider(avatar)!
                      : const AssetImage(DemoAssets.person))),
            ),
          ),
        ),
        if (verfied != 0)
          Positioned(
              top: 0,
              right: AppHeight.s4,
              child: SvgPicture.asset(
                IconAssets.color,
                width: AppWidth.s14,
              )),
        Positioned(bottom: AppHeight.s3, child: Text((flag ?? '').tr())),
      ],
    );
  }
}

//
// class PhoneTextField extends StatefulWidget {
//   final TextEditingController? controller;
//   final String? hintText;
//   final Widget? prefixIcon;
//   final Widget? suffixIcon;
//   final TextInputType? keyboardType;
//   final String? Function(String?)? validator;
//   final void Function(String)? onChanged;
//   final void Function(String)? onSubmitted;
//   final void Function(String)? onCountryCodeChanged;
//   final bool autoFocus;
//   final EdgeInsetsGeometry? contentPadding;
//   final Color? hintTextColor;
//   final Color? textColor;
//   final Color? backgroundColor;
//   final InputBorder? border;
//   final String? icon;
//   final isWhatsApp;
//   const PhoneTextField({
//     Key? key,
//     this.controller,
//     this.hintText,
//     this.prefixIcon,
//     this.suffixIcon,
//     this.keyboardType,
//     this.validator,
//     this.onChanged,
//     this.onSubmitted,
//     this.onCountryCodeChanged,
//     this.autoFocus = false,
//     this.contentPadding,
//     this.hintTextColor,
//     this.textColor,
//     this.backgroundColor,
//     this.border,
//     this.icon,
//     this.isWhatsApp = false,
//   }) : super(key: key);
//
//   @override
//   State<PhoneTextField> createState() => _PhoneTextFieldState();
// }
// class _PhoneTextFieldState extends State<PhoneTextField> {
//   String _phoneNumber = '+971';
//
//   @override
//   void initState() {
//     super.initState();
//     // Call the callback with initial country code
//     widget.onCountryCodeChanged?.call(_phoneNumber);
//    // getCountryCode();
//   }
//
//   getCountryCode() async {
//     final countryCode = getIt<AppPrefs>().getCountry();
//     if (countryCode != null) {
//       final dialCode = Country.tryParse(countryCode.countryCode)?.phoneCode;
//       _phoneNumber = '+$dialCode';
//     } else {
//       final countrysd = PlatformDispatcher.instance.locale;
//       final dialCode = Country.tryParse(countrysd.countryCode ?? '')?.phoneCode;
//       _phoneNumber = '+$dialCode';
//     }
//
//     setState(() {});
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return TextFormField(
//      // textDirection: TextDirection.rtl,
//       inputFormatters: [FilteringTextInputFormatter.allow(RegexManager.phoneRegex)],
//       controller: widget.controller,
//       autofocus: widget.autoFocus,
//       cursorColor: ColorManager.primary,
//       cursorWidth: 2,
//       keyboardType: widget.keyboardType ?? TextInputType.phone,
//       validator: widget.validator,
//       onChanged: widget.onChanged,
//       onFieldSubmitted: widget.onSubmitted,
//       style: TextStyle(color: widget.textColor),
//       decoration: InputDecoration(
//         hintText: widget.hintText ?? '${LocaleKeys.phone_hint.tr()} *',
//         hintStyle: TextStyle(color: widget.hintTextColor?? ColorManager.searchBarColor, fontSize: FontSize.s13, height: 2),
//         suffixIcon: widget.suffixIcon ?? Container(
//           constraints: BoxConstraints(
//             minWidth: AppWidth.s80,
//             maxWidth: AppWidth.s100,
//           ),
//           child: TextButton.icon(
//             label: Text(
//               _phoneNumber,
//              // textDirection: TextDirection.ltr,
//               style: Theme.of(context)
//                   .textTheme
//                   .labelSmall!
//                   .copyWith(color: ColorManager.black),
//             ),
//             icon: const Icon(
//               Icons.keyboard_arrow_down,
//               color: ColorManager.black,
//             ),
//             onPressed: () {
//               showCountryPicker(
//                 context: context,
//                 showPhoneCode: true,
//                 exclude: Platform.isIOS ? <String>['SY', 'IR'] : null,
//                 onSelect: (country) {
//                   setState(() {
//                     _phoneNumber = '+${country.phoneCode}';
//                   });
//                   // Call the callback to notify parent about country code change
//                   widget.onCountryCodeChanged?.call(_phoneNumber);
//                 },
//               );
//             },
//           ),
//         ),
//         contentPadding: widget.contentPadding ?? const EdgeInsets.all(12),
//
//         enabledBorder: widget.border ?? OutlineInputBorder(
//           borderRadius: BorderRadius.circular(AppRadius.s12),
//           borderSide: BorderSide.none,
//         ),
//         border: widget.border ?? OutlineInputBorder(
//           borderRadius: BorderRadius.circular(AppRadius.s12),
//           borderSide: BorderSide.none,
//         ),
//         filled: true,
//         fillColor: widget.backgroundColor ?? ColorManager.white,
//         errorStyle: const TextStyle(
//           fontWeight: FontWeight.w300,
//           color: ColorManager.red,
//           fontSize: 12,
//         ),
//       ),
//     );
//   }
// }


class CustomInfoText extends StatelessWidget {
  const CustomInfoText({
    super.key,
    required this.text,
    this.textColor,
  });
  final String text;
  final Color? textColor;
  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SvgPicture.asset(
          IconAssets.color,
          width: AppSize.s18,
        ),
        SizedBox(
          width: AppWidth.s5,
        ),
        Expanded(
          child: Text(
            text,
            style: getMediumStyle(
                fontSize: FontSize.s12,
                color: textColor ?? ColorManager.primaryDark),
          ),
        ),
      ],
    );
  }
}



class PrimarySwitch extends StatefulWidget {
  const PrimarySwitch({
    super.key,
    required this.onValueChanged,
    required this.isSelected,
  });
  final Function(bool) onValueChanged;
  final bool isSelected;

  @override
  State<PrimarySwitch> createState() => _PrimarySwitchState();
}


class _PrimarySwitchState extends State<PrimarySwitch> {
  bool isSelected = false;
  @override
  void initState() {
    super.initState();
    isSelected = widget.isSelected;
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(AppRadius.s20),
      onTap: () {
        setState(() {
          isSelected = !isSelected;
        });
        widget.onValueChanged(isSelected);
      },
      child: Container(
        height: AppHeight.s24,
        width: AppWidth.s24,
        alignment: Alignment.center,
        child: Container(
          height: AppHeight.s14,
          width: AppWidth.s14,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.s2),
            color: isSelected ? ColorManager.primaryDark : ColorManager.white,
            border: Border.all(
              color: ColorManager.black,
              width: AppSize.s05,
            ),
          ),
          alignment: Alignment.center,
          child: isSelected
              ? SvgPicture.asset(
                  IconAssets.color,
                  width: AppWidth.s8,
                )
              : null,
        ),
      ),
    );
  }
}


class CircularColorAvatar extends StatelessWidget {
  final List<Color> colors;
  final Size size;

  const CircularColorAvatar({
    required this.colors,
    required this.size,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    if (colors.isEmpty) {
      return Container(
        height: size.height,
        width: size.width,
        alignment: Alignment.center,
        decoration: BoxDecoration(
            border: Border.all(color: ColorManager.black),
            shape: BoxShape.circle),
      );
    }
    final sizes = List<double>.filled(colors.length, 1.0 / colors.length);

    return Container(
      decoration: BoxDecoration(
          border: Border.all(color: ColorManager.grey),
          shape: BoxShape.circle),
      child: CustomPaint(
        size: size, // Size of the circle
        painter: _CirclePainter(colors: colors, sizes: sizes),
      ),
    );
  }
}


class _CirclePainter extends CustomPainter {
  final List<Color> colors;
  final List<double> sizes;

  _CirclePainter({
    required this.colors,
    required this.sizes,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromCircle(
      center: Offset(size.width / 2, size.height / 2),
      radius: size.width / 2,
    );

    double startAngle = -90 * (3.141592653589793 / 180); // Start at the top (-90 degrees in radians)

    for (int i = 0; i < colors.length; i++) {
      final sweepAngle =
          sizes[i] * 360 * (3.141592653589793 / 180); // Convert to radians
      final paint = Paint()
        ..color = colors[i]
        ..style = PaintingStyle.fill;

      canvas.drawArc(rect, startAngle, sweepAngle, true, paint);
      startAngle += sweepAngle; // Update the start angle for the next segment
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}


class PrimaryNetworkImage extends StatelessWidget {
  const PrimaryNetworkImage(
      {super.key,
      required this.image,
      required this.height,
      required this.width,
      this.borderRadius,
      this.isCircle = false});

  final String image;
  final double height;
  final double width;
  final BorderRadiusGeometry? borderRadius;
  final bool isCircle;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: isCircle
          ? BorderRadius.circular(AppRadius.s50)
          : borderRadius ?? BorderRadius.circular(AppRadius.s8),
      child: OctoImage(
        image: CachedNetworkImageProvider(image),
        height: height,
        width: width,
        fit: BoxFit.cover,
        placeholderBuilder: (context) => CustomShimmerCardW(
          height: height,
          width: width,
          padding: const EdgeInsets.all(0),
          borderRadius: borderRadius ?? BorderRadius.circular(AppRadius.s8),
          circler: isCircle,
        ),
        errorBuilder: (context, objt, stackrace) {
          return Container(
            height: height,
            width: width,
            decoration: BoxDecoration(
                color: ColorManager.white,
                borderRadius: isCircle
                    ? null
                    : borderRadius ?? BorderRadius.circular(AppRadius.s8),
                shape: isCircle ? BoxShape.circle : BoxShape.rectangle),
            alignment: Alignment.center,
            child: Image.asset(
              ImageAssets.logo,
              height: height,
              width: height,
            ),
          );
        },
      ),
    );
  }
}


// class VideoPlayerWidget extends StatefulWidget {
//   final String videoUrl;
//   final double? aspectRatio;
//   const VideoPlayerWidget(
//       {super.key, required this.videoUrl, this.aspectRatio});
//
//   @override
//   State<VideoPlayerWidget> createState() => _VideoPlayerWidgetState();
// }
// class _VideoPlayerWidgetState extends State<VideoPlayerWidget> {
//   late VideoPlayerController _controller;
//   bool _showPlayPauseIcon = false;
//
//   @override
//   void initState() {
//     super.initState();
//     _controller = VideoPlayerController.network(widget.videoUrl)
//       ..initialize().then((_) {
//         setState(() {
//           _controller.play(); // Auto-play the video
//         });
//       });
//   }
//
//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }
//
//   void _togglePlayPause() {
//     setState(() {
//       if (_controller.value.isPlaying) {
//         _controller.pause();
//         _showPlayPauseIcon = true; // Show icon when paused
//       } else {
//         _controller.play();
//         _showPlayPauseIcon = false; // Hide icon when playing
//       }
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return _controller.value.isInitialized
//         ? GestureDetector(
//             onTap: _togglePlayPause,
//             child: Stack(
//               alignment: Alignment.center,
//               children: [
//                 ClipRRect(
//                     borderRadius: BorderRadius.circular(8),
//                     child: VideoPlayer(_controller)),
//                 if (_showPlayPauseIcon)
//                   Icon(
//                     _controller.value.isPlaying
//                         ? Icons.pause
//                         : Icons.play_arrow,
//                     size: 64,
//                     color: Colors.white,
//                   ),
//               ],
//             ),
//           )
//         : const Center(child: CircularProgressIndicator());
//   }
// }


// class PriceBandW extends StatelessWidget {
//   const PriceBandW({super.key, this.price = '1000', this.oldPrice = '', this.isFullScreen = true});
//   final String price;
//   final String oldPrice;
//   final bool isFullScreen;
//   @override
//   Widget build(BuildContext context) {
//     final intPrice = num.parse(price);
//     if (intPrice <= 0) return const SizedBox();
//     return isFullScreen
//         ? Row(
//       children: [
//         Text(
//           '${getIt<AppPrefs>().convertPrice(double.parse(price)).toStringAsFixed(2)}',
//           style: Theme.of(context).textTheme.labelMedium?.copyWith(
//                 color: const Color(0xff070E74),
//                 fontWeight: FontWeight.bold,
//               ),
//         ),
//         Text(
//           " ${getIt<AppPrefs>().getCurrencyCode()} ",
//           style: Theme.of(context)
//               .textTheme
//               .bodyMedium
//               ?.copyWith(color: ColorManager.primaryDark.withOpacity(0.8)),
//         ),
//         SizedBox(
//           width: AppWidth.s5,
//         ),
//         if (oldPrice.isNotEmpty &&
//             num.parse(oldPrice) != 0 &&
//             num.parse(oldPrice) != num.parse(price))
//           Text(
//             '${getIt<AppPrefs>().convertPrice(double.parse(oldPrice)).toStringAsFixed(2)} ',
//
//             style: TextStyle(
//                 fontSize: FontSize.s14,
//                 decoration: TextDecoration.lineThrough,
//                 decorationColor: Colors.red,
//                 decorationThickness: 1,
//                 decorationStyle: TextDecorationStyle.double),
//           )
//       ],
//     )
//         :Column(
//
//       mainAxisAlignment: MainAxisAlignment.start,
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         SizedBox(
//           height: AppHeight.s5,
//         ),
//         Row(
//           children: [
//             Text(
//               '${getIt<AppPrefs>().convertPrice(double.parse(price)).toStringAsFixed(2)}',
//               style: Theme.of(context).textTheme.labelMedium?.copyWith(
//                 color: const Color(0xff070E74),
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//             Text(
//               " ${getIt<AppPrefs>().getCurrencyCode()} ",
//               style: Theme.of(context)
//                   .textTheme
//                   .bodyMedium
//                   ?.copyWith(color: ColorManager.primaryDark.withOpacity(0.8)),
//             ),
//           ],
//         ),
//
//         SizedBox(
//           width: AppWidth.s5,
//         ),
//         if (oldPrice.isNotEmpty &&
//             num.parse(oldPrice) != 0 &&
//             num.parse(oldPrice) != num.parse(price))
//           Text(
//             '${getIt<AppPrefs>().convertPrice(double.parse(oldPrice)).toStringAsFixed(2)} ',
//
//             style: TextStyle(
//                 fontSize: FontSize.s14,
//                 decoration: TextDecoration.lineThrough,
//                 decorationColor: Colors.red,
//                 decorationThickness: 1,
//                 decorationStyle: TextDecorationStyle.double),
//           )
//       ],
//     );
//   }
// }


class SecondaryELevatedBtn extends StatelessWidget {
  final double? height;
  final double? width;
  final Widget? child;
  final String? title;
  final VoidCallback onPressed;
  final double? borderRadius;
  final bool darkMood;
  final Color? color;

  const SecondaryELevatedBtn(
      {super.key,
      this.height,
      this.width,
      this.child,
      this.title,
      required this.onPressed,
      this.borderRadius,
      this.darkMood = false,
      this.color});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height ?? AppHeight.s40,
      width: width ?? AppWidth.s150,
      child: TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          backgroundColor: color ??
              (darkMood ? ColorManager.primaryDark : ColorManager.primary),
          foregroundColor:
              darkMood ? ColorManager.primary : ColorManager.primaryDark,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? AppRadius.s5),
          ),
          padding: EdgeInsets.zero,
        ),
        child: FittedBox(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: AppWidth.s10),
            child: child ??
                Text(
                  title ?? '',
                  maxLines: 1,
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                        color: darkMood
                            ? ColorManager.primary
                            : ColorManager.primaryDark,
                      ),
                ),
          ),
        ),
      ),
    );
  }
}


// pickLanguageSheet(BuildContext context, {VoidCallback? onLanguageChanged}) {
//   showAdaptiveActionSheet(
//       useRootNavigator: true,
//       context: context,
//       androidBorderRadius: 30,
//       cancelAction: CancelAction(title: Text(LocaleKeys.cancel.tr())), //
//       actions: <BottomSheetAction>[
//         BottomSheetAction(
//             title: Text(LocaleKeys.arabic.tr(),
//                 style: Theme.of(context).textTheme.labelMedium!),
//             onPressed: (_) async {
//               await _changeLanguage(context, 'ar', onLanguageChanged);
//               context.pop();
//             }),
//         BottomSheetAction(
//             title: Text(LocaleKeys.english.tr(),
//                 style: Theme.of(context).textTheme.labelMedium!),
//             onPressed: (_) async {
//               await _changeLanguage(context, 'en', onLanguageChanged);
//               context.pop();
//             })
//       ]);
// }


// class LanguageSelectorWidget extends StatelessWidget {
//   final VoidCallback? onLanguageChanged;
//
//   const LanguageSelectorWidget({super.key, this.onLanguageChanged});
//
//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         Icon(Icons.language, color: Colors.blue),
//         const SizedBox(width: 8),
//         Text(
//           getCurrentLanguageDisplayName(context),
//           style: Theme.of(context).textTheme.labelMedium,
//         ),
//         const SizedBox(width: 8),
//         TextButton(
//           onPressed: () {
//             pickLanguageSheet(context, onLanguageChanged: onLanguageChanged);
//           },
//           child: Text(LocaleKeys.change.tr()),
//         ),
//       ],
//     );
//   }
// }

class ProfileImage extends StatefulWidget {
  ProfileImage({super.key, this.onImageSelected, this.avatar});
  final Function(List<File> files)? onImageSelected;
  String? avatar;
  @override
  State<ProfileImage> createState() => _ProfileImageState();
}

class _ProfileImageState extends State<ProfileImage> {
  List<File> selectedImages = [];

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
       // final files = pickMediaSheet(context, PickMediaType.image, true);
       // selectedImages = await files ?? [];
        setState(() {
          widget.onImageSelected!(selectedImages);
        });
      },
      child: selectedImages.isNotEmpty
          ? ClipRRect(
        borderRadius: BorderRadius.circular(AppRadius.s50),
        child: Image.file(
          selectedImages.first,
          width: AppWidth.s80,
          height: AppHeight.s80,
          fit: BoxFit.cover,
        ),
      )
          : widget.avatar!.isNotEmpty
              ? Stack(
                children: [
                  ClipRRect(
                      borderRadius: BorderRadius.circular(AppRadius.s50),
                      child: PrimaryNetworkImage(
                        image: widget.avatar!,
                        height: AppHeight.s80,
                        width: AppWidth.s80,
                        isCircle: true,
                      ),
                    ),
                  const  Positioned(
                   bottom: 0,
                   child:  CircleAvatar(
                      backgroundColor: ColorManager.lightGrey,
                      radius: 16,
                      child: Icon(
                        Icons.camera_alt,
                        color: ColorManager.black,
                        size: 18,
                      ),
                    ),
                 ),
                ],
              )
              :

      CircleAvatar(
          radius: AppRadius.s40,
          backgroundColor: Colors.transparent,
          child: Container(
                  decoration: BoxDecoration(
                      color: ColorManager.lightGrey,
                      borderRadius: BorderRadius.circular(50)),
                  width: AppWidth.s70,
                  height: AppHeight.s70,
                  child: const Icon(
                    Icons.camera_alt,
                    color: ColorManager.black,
                  ),
                )),
    );
  }
}


class PrimaryLoadingIndicator extends StatelessWidget {
  const PrimaryLoadingIndicator({super.key, this.size, this.color});
  final double? size;
  final Color? color;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: size ?? AppHeight.s40,
      child: LoadingAnimationWidget.staggeredDotsWave(
        color: color ?? ColorManager.black,
        size: size ?? AppWidth.s40,
      ),
    );
  }
}


class TwoItemSwitchCard extends StatefulWidget {
  final Function(int) onSelect;
  final String firstSelect;
  final String secondSelect;
  final int initalSelect;
 // final CategoryTypes? categoryTypes;
  const TwoItemSwitchCard(
      {super.key,
      required this.onSelect,
      required this.firstSelect,
      required this.secondSelect,
      this.initalSelect = 0,
     // this.categoryTypes
      });

  @override
  State<TwoItemSwitchCard> createState() => _TwoItemSwitchCardState();
}


Future<dynamic> primaryLoadingDialoge(BuildContext contex, {String message = ''}) {
  return showDialog(
      context: contex,
      useSafeArea: false,
      barrierDismissible: false,
      useRootNavigator: true,
      builder: (_) {
        return Dialog(
          backgroundColor: Colors.transparent,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                LoadingAnimationWidget.discreteCircle(
                  color: ColorManager.white,
                  secondRingColor: ColorManager.error,
                  thirdRingColor: ColorManager.success,
                  size: AppSize.s45,
                ),
                SizedBox(height: AppHeight.s10),
                Text(
                  message,
                  style: Theme.of(contex)
                      .textTheme
                      .bodyMedium!
                      .copyWith(color: ColorManager.white),
                ),
              ],
            ),
          ),
        );
      });
}


class _TwoItemSwitchCardState extends State<TwoItemSwitchCard> {
  int currentSelect = 0;
  @override
  void initState() {
    super.initState();
    currentSelect = widget.initalSelect;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppSize.s4),
      decoration: BoxDecoration(
        border: Border.all(color: ColorManager.black, width: AppSize.s1),
        borderRadius: BorderRadius.circular(AppRadius.s10),
      ),
      child: Row(
        children: [
          toggoleBtn(context, currentSelect == 0, widget.firstSelect, () {
            setState(() {
              currentSelect = 0;
              widget.onSelect(currentSelect);
            });
          }),
          toggoleBtn(context, currentSelect == 1, widget.secondSelect, () {
            setState(() {
              currentSelect = 1;
              widget.onSelect(currentSelect);
            });
          }),
        ],
      ),
    );
  }

  Expanded toggoleBtn(
      BuildContext context, bool isSelected, String title, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
              color: isSelected ? ColorManager.primary : Colors.transparent,
              borderRadius: BorderRadius.circular(AppRadius.s10)),
          height: AppHeight.s40,
          child: Center(
            child: Text(
              title,
              style: Theme.of(context)
                  .textTheme
                  .labelMedium!
                  .copyWith(color: ColorManager.black),
            ),
          ),
        ),
      ),
    );
  }
}


class ErrorW extends StatelessWidget {
  const ErrorW({super.key, this.title, this.onRetry});
  final String? title;
  final VoidCallback? onRetry;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset(ImageAssets.error),
          SizedBox(height: AppHeight.s5),
          Text(
            title ?? LocaleKeys.somethingWentWrong.tr(),
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          if (onRetry != null)
            TextButton(onPressed: onRetry, child: Text(LocaleKeys.retry.tr()))
        ],
      ),
    );
  }
}

class CommonIconButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final Widget icon;
  final Widget label;
  final Color? backgroundColor;
  final EdgeInsetsGeometry? padding;
  final OutlinedBorder? shape;
  final double? elevation;
  final double? minWidth;
  final double? minHight;


  const CommonIconButton({
    Key? key,
    required this.onPressed,
    required this.icon,
    required this.label,
    this.backgroundColor,
    this.padding,
    this.shape,
    this.elevation,
    this.minWidth,
    this.minHight,

  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: minWidth,
      height: minHight ?? AppHeight.s48,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: icon,
        label: label,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          padding: padding,
          shape: shape,
          elevation: elevation,
          textStyle: Theme.of(context).textTheme.bodyMedium!.copyWith(height: 2),
        ),
      ),
    );
  }
}

class SearchNotFoundWidget extends StatelessWidget {
  final String? title;
  final String? subtitle;
  final double? imageSize;
  final String? imagePath;

  const SearchNotFoundWidget({
    super.key,
    this.title,
    this.subtitle,
    this.imageSize,
    this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            imagePath ?? 'assets/images/searchGif.gif',
            height: imageSize ?? AppHeight.s120,
            width: imageSize ?? AppWidth.s120,
          ),
          SizedBox(height: AppHeight.s16),
          Text(
            title ?? LocaleKeys.no.tr(),
            style: getBoldStyle(
              color: ColorManager.grey,
              fontSize: FontSize.s16,
            ),
            textAlign: TextAlign.center,
          ),
          if (subtitle != null) ...[
            SizedBox(height: AppHeight.s8),
            Text(
              subtitle!,
              style: getRegularStyle(
                color: ColorManager.grey.withValues(alpha: 0.7),
                fontSize: FontSize.s14,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ],
      ),
    );
  }
}

class LoadingGear extends StatelessWidget {
  const LoadingGear({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: CircularProgressIndicator(color: ColorManager.primary,),
    );
  }
}


