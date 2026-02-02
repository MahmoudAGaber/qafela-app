import 'package:flutter/material.dart';
import '../../common/avatar_image.dart';
import '../../resources/color_manager.dart';
import '../../resources/values_manager.dart';
import '../../resources/style_manager.dart';
import '../../resources/font_manager.dart';

class ProfileAvatarEditor extends StatelessWidget {
  final String? avatarUrl;
  final VoidCallback onTap;

  const ProfileAvatarEditor({
    super.key,
    this.avatarUrl,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            // Main Avatar Circle
            Container(
              width: AppWidth.s120,
              height: AppHeight.s120,
              decoration: BoxDecoration(
                color: ColorManager.backgroundLight,
                shape: BoxShape.circle,
                border: Border.all(
                  color: ColorManager.secondaryDark,
                  width: 2,
                ),
              ),
              child: avatarUrl != null
                  ? ClipOval(
                      child: AvatarImage(
                        imagePath: avatarUrl,
                        fit: BoxFit.cover,
                        errorWidget: Icon(
                          Icons.person,
                          size: AppSize.s60,
                          color: ColorManager.secondaryDark,
                        ),
                      ),
                    )
                  : Icon(
                      Icons.person,
                      size: AppSize.s60,
                      color: ColorManager.secondaryDark,
                    ),
            ),
            
            // Camera Icon Overlay
            Positioned(
              bottom: 0,
              right: 0,
              child: GestureDetector(
                onTap: onTap,
                child: Container(
                  width: AppWidth.s40,
                  height: AppHeight.s40,
                  decoration: BoxDecoration(
                    color: ColorManager.primaryLight,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: ColorManager.secondaryDark,
                      width: 2,
                    ),
                  ),
                  child: Icon(
                    Icons.camera_alt_rounded,
                    color: ColorManager.secondaryDark,
                    size: AppSize.s20,
                  ),
                ),
              ),
            ),
          ],
        ),
        
        SizedBox(height: AppHeight.s16),
        
        // Change Picture Text
        GestureDetector(
          onTap: onTap,
          child: Text(
            'تغيير الصورة',
            style: getRegularStyle(
              fontSize: FontSize.s14,
              color: ColorManager.white,
            ),
          ),
        ),
      ],
    );
  }
}





