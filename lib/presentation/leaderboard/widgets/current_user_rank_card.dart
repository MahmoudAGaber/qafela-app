import 'package:flutter/material.dart';
import '../../resources/color_manager.dart';
import '../../common/avatar_image.dart';
import '../../resources/values_manager.dart';
import '../../resources/style_manager.dart';
import '../../resources/font_manager.dart';

class CurrentUserRankCard extends StatelessWidget {
  final int rank;
  final int points;
  final String? avatar;
  final String username;

  const CurrentUserRankCard({
    super.key,
    required this.rank,
    required this.points,
    this.avatar,
    this.username = 'أنت',
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(AppWidth.s16),
      padding: EdgeInsets.all(AppWidth.s20),
      decoration: BoxDecoration(
        color: ColorManager.secondaryDark,
        borderRadius: BorderRadius.circular(AppRadius.s20),
        border: Border.all(
          color: ColorManager.primaryLight,
          width: 2,
        ),
      ),
      child: Row(
        children: [
          // Avatar
          CircleAvatar(
            radius: AppWidth.s28,
            backgroundColor: ColorManager.backgroundDark,
            backgroundImage: avatar != null ? getAvatarImageProvider(avatar) : null,
            child: avatar == null
                ? Icon(
                    Icons.person,
                    color: ColorManager.white,
                    size: AppSize.s28,
                  )
                : null,
          ),
          
          SizedBox(width: AppWidth.s16),
          
          // User Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      username,
                      style: getBoldStyle(
                        fontSize: FontSize.s18,
                        color: ColorManager.white,
                      ),
                    ),
                    SizedBox(width: AppWidth.s8),
                    Text(
                      'المركز الحالي',
                      style: getRegularStyle(
                        fontSize: FontSize.s12,
                        color: ColorManager.white.withValues(alpha: 0.7),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: AppHeight.s4),
                Text(
                  '${points.toString().replaceAllMapped(
                    RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
                    (Match m) => '${m[1]},',
                  )} نقطة',
                  style: getBoldStyle(
                    fontSize: FontSize.s16,
                    color: ColorManager.primaryLight,
                  ),
                ),
              ],
            ),
          ),
          
          // Rank Number
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: AppWidth.s16,
              vertical: AppHeight.s12,
            ),
            decoration: BoxDecoration(
              color: ColorManager.primaryLight.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(AppRadius.s12),
            ),
            child: Text(
              '$rank',
              style: getBoldStyle(
                fontSize: FontSize.s24,
                color: ColorManager.primaryLight,
              ),
            ),
          ),
        ],
      ),
    );
  }
}





