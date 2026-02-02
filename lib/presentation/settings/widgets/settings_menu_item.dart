import 'package:flutter/material.dart';
import '../../resources/color_manager.dart';
import '../../resources/values_manager.dart';
import '../../resources/style_manager.dart';
import '../../resources/font_manager.dart';

class SettingsMenuItem extends StatelessWidget {
  final IconData icon;
  final Color iconBackgroundColor;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;
  final bool showNotificationDot;

  const SettingsMenuItem({
    super.key,
    required this.icon,
    required this.iconBackgroundColor,
    required this.title,
    required this.subtitle,
    this.onTap,
    this.showNotificationDot = false,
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
                  width: AppWidth.s48,
                  height: AppHeight.s48,
                  decoration: BoxDecoration(
                    color: iconBackgroundColor,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    icon,
                    color: ColorManager.white,
                    size: AppSize.s24,
                  ),
                ),
                
                SizedBox(width: AppWidth.s16),
                
                // Title and Subtitle
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: getBoldStyle(
                          fontSize: FontSize.s16,
                          color: ColorManager.white,
                        ),
                      ),
                      SizedBox(height: AppHeight.s4),
                      Text(
                        subtitle,
                        style: getRegularStyle(
                          fontSize: FontSize.s12,
                          color: ColorManager.white.withValues(alpha: 0.6),
                        ),
                      ),
                    ],
                  ),
                ),
                
                // Notification dot (if needed)
                if (showNotificationDot)
                  Container(
                    width: AppWidth.s8,
                    height: AppHeight.s8,
                    decoration: BoxDecoration(
                      color: ColorManager.error,
                      shape: BoxShape.circle,
                    ),
                  ),
                
                SizedBox(width: AppWidth.s8),
                
                // Arrow icon
                Icon(
                  Icons.arrow_forward_ios_rounded,
                  color: ColorManager.white.withValues(alpha: 0.6),
                  size: AppSize.s16,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}


