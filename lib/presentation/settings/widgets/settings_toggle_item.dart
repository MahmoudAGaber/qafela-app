import 'package:flutter/material.dart';
import '../../resources/color_manager.dart';
import '../../resources/values_manager.dart';
import '../../resources/style_manager.dart';
import '../../resources/font_manager.dart';

class SettingsToggleItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final bool value;
  final ValueChanged<bool> onChanged;

  const SettingsToggleItem({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: AppHeight.s12),
      decoration: BoxDecoration(
        color: ColorManager.secondaryDark,
        borderRadius: BorderRadius.circular(AppRadius.s16),
      ),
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
            
            // Toggle Switch
            Switch(
              value: value,
              onChanged: onChanged,
              activeColor: ColorManager.primaryLight,
              inactiveThumbColor: ColorManager.white.withValues(alpha: 0.3),
              inactiveTrackColor: ColorManager.darkGrey.withValues(alpha: 0.5),
            ),
          ],
        ),
      ),
    );
  }
}







