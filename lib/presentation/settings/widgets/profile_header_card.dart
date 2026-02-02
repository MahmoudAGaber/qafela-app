import 'package:flutter/material.dart';
import '../../resources/color_manager.dart';
import '../../resources/values_manager.dart';
import '../../resources/style_manager.dart';
import '../../resources/font_manager.dart';

class ProfileHeaderCard extends StatelessWidget {
  final String? avatar;
  final String name;
  final VoidCallback? onTap;

  const ProfileHeaderCard({
    super.key,
    this.avatar,
    required this.name,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: AppHeight.s16),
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
                // Avatar Icon
                Container(
                  width: AppWidth.s56,
                  height: AppHeight.s56,
                  decoration: BoxDecoration(
                    color: ColorManager.info.withValues(alpha: 0.8),
                    shape: BoxShape.circle,
                  ),
                  child: avatar != null
                      ? ClipOval(
                          child: Image.network(
                            avatar!,
                            fit: BoxFit.cover,
                          ),
                        )
                      : Icon(
                          Icons.person,
                          color: ColorManager.white,
                          size: AppSize.s28,
                        ),
                ),
                
                SizedBox(width: AppWidth.s16),
                
                // Name and Subtitle
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: getBoldStyle(
                          fontSize: FontSize.s18,
                          color: ColorManager.white,
                        ),
                      ),
                      SizedBox(height: AppHeight.s4),
                      Text(
                        'تحديث البيانات والصورة الرمزية',
                        style: getRegularStyle(
                          fontSize: FontSize.s12,
                          color: ColorManager.white.withValues(alpha: 0.6),
                        ),
                      ),
                    ],
                  ),
                ),
                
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


