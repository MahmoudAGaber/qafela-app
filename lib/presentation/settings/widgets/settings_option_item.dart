import 'package:flutter/material.dart';
import '../../resources/color_manager.dart';
import '../../resources/values_manager.dart';
import '../../resources/style_manager.dart';
import '../../resources/font_manager.dart';

class SettingsOptionItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? value;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool showArrow;

  const SettingsOptionItem({
    super.key,
    required this.icon,
    required this.title,
    this.value,
    this.trailing,
    this.onTap,
    this.showArrow = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: AppHeight.s12),
      decoration: BoxDecoration(
        color: ColorManager.secondaryDark,
        borderRadius: BorderRadius.circular(AppRadius.s16),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppRadius.s16),
          child: Padding(
            padding: EdgeInsets.all(AppWidth.s16),
            child: Row(
              children: [
                // Icon
                Container(
                  width: AppWidth.s40,
                  height: AppHeight.s40,
                  decoration: BoxDecoration(
                    color: ColorManager.primaryLight.withValues(alpha: 0.2),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    icon,
                    color: ColorManager.primaryLight,
                    size: AppSize.s20,
                  ),
                ),
                
                SizedBox(width: AppWidth.s16),
                
                // Title
                Expanded(
                  child: Text(
                    title,
                    style: getBoldStyle(
                      fontSize: FontSize.s16,
                      color: ColorManager.white,
                    ),
                  ),
                ),
                
                // Value or Trailing Widget
                if (value != null)
                  Text(
                    value!,
                    style: getRegularStyle(
                      fontSize: FontSize.s14,
                      color: ColorManager.white.withValues(alpha: 0.7),
                    ),
                  ),
                
                if (trailing != null) trailing!,
                
                if (showArrow && onTap != null) ...[
                  SizedBox(width: AppWidth.s8),
                  Icon(
                    Icons.arrow_forward_ios_rounded,
                    color: ColorManager.white.withValues(alpha: 0.6),
                    size: AppSize.s16,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}


