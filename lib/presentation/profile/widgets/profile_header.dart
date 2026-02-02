import 'package:flutter/material.dart';
import '../../common/avatar_image.dart';
import '../../resources/color_manager.dart';
import '../../resources/values_manager.dart';
import '../../resources/style_manager.dart';
import '../../resources/font_manager.dart';

class ProfileHeader extends StatelessWidget {
  final String? avatar;
  final String name;
  final String username;

  const ProfileHeader({
    super.key,
    this.avatar,
    required this.name,
    required this.username,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Avatar with gold border
        Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: ColorManager.primaryLight,
              width: 3,
            ),
          ),
          child: avatar != null
              ? ClipOval(
                  child: AvatarImage(
                    imagePath: avatar,
                    size: AppWidth.s50 * 2,
                    fit: BoxFit.cover,
                    errorWidget: Icon(
                      Icons.person,
                      size: AppSize.s50,
                      color: ColorManager.secondaryDark,
                    ),
                  ),
                )
              : CircleAvatar(
                  radius: AppWidth.s50,
                  backgroundColor: ColorManager.backgroundLight,
                  child: Icon(
                    Icons.person,
                    size: AppSize.s50,
                    color: ColorManager.secondaryDark,
                  ),
                ),
        ),
        
        SizedBox(height: AppHeight.s16),
        
        // Name
        Text(
          name,
          style: getBoldStyle(
            fontSize: FontSize.s24,
            color: ColorManager.white,
          ),
        ),
        
        SizedBox(height: AppHeight.s8),
        
        // Username Badge
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: AppWidth.s16,
            vertical: AppHeight.s8,
          ),
          decoration: BoxDecoration(
            color: ColorManager.primaryLight,
            borderRadius: BorderRadius.circular(AppRadius.s20),
          ),
          child: Text(
            username,
            style: getBoldStyle(
              fontSize: FontSize.s14,
              color: ColorManager.secondaryDark,
            ),
          ),
        ),
      ],
    );
  }
}





