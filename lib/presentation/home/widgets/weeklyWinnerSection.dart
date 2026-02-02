import 'package:flutter/material.dart';

import '../../../domain/models/model.dart';
import '../../resources/color_manager.dart';
import '../../resources/font_manager.dart';
import '../../resources/style_manager.dart';
import '../../resources/values_manager.dart';
import '../../common/avatar_image.dart';

class WeeklyWinnerSection extends StatelessWidget {
  final LastWeekWinnerM? lastWeekWinner;

  const WeeklyWinnerSection({
    super.key,
    this.lastWeekWinner,
  });

  @override
  Widget build(BuildContext context) {
    // If no winner, show default or empty state
    if (lastWeekWinner == null) {
      return const SizedBox.shrink();
    }

    final winner = lastWeekWinner!;
    final displayName = winner.fullName ?? winner.username ?? 'بطل الصحراء';
    final points = winner.points;
    return Container(
      padding: EdgeInsets.all(AppWidth.s20),
      decoration: BoxDecoration(
        color: ColorManager.secondaryDark,
        borderRadius: BorderRadius.circular(AppRadius.s20),
        boxShadow: [
          BoxShadow(
            color: ColorManager.shadowColor,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Right side - Text
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "نجم الأسبوع",
                  style: getRegularStyle(
                    fontSize: FontSize.s14,
                    color: ColorManager.white.withValues(alpha: 0.8),
                  ),
                ),
                SizedBox(height: AppHeight.s4),
                Text(
                  "بطل الصحراء",
                  style: getBoldStyle(
                    fontSize: FontSize.s18,
                    color: ColorManager.primaryLight,
                  ),
                ),
                SizedBox(height: AppHeight.s4),
                Text(
                  "جمع أكبر عدد من الكنوز الأسبوع الماضي",
                  style: getRegularStyle(
                    fontSize: FontSize.s12,
                    color: ColorManager.white.withValues(alpha: 0.7),
                  ),
                ),
              ],
            ),
          ),
          
          SizedBox(width: AppWidth.s16),
          
          // Left side - Avatar with trophy
          Column(
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  CircleAvatar(
                    radius: AppWidth.s32,
                    backgroundColor: ColorManager.primaryLight,
                    backgroundImage: winner.avatarUrl != null 
                        ? getAvatarImageProvider(winner.avatarUrl!)
                        : null,
                    child: winner.avatarUrl == null
                        ? Icon(
                            Icons.person,
                            color: ColorManager.secondaryDark,
                            size: AppSize.s32,
                          )
                        : null,
                  ),
                  Positioned(
                    bottom: -AppHeight.s4,
                    right: -AppWidth.s4,
                    child: Container(
                      padding: EdgeInsets.all(AppWidth.s4),
                      decoration: BoxDecoration(
                        color: ColorManager.primary,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: ColorManager.white,
                          width: 2,
                        ),
                      ),
                      child: Icon(
                        Icons.emoji_events_rounded,
                        color: ColorManager.white,
                        size: AppSize.s16,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: AppHeight.s8),
              Text(
                displayName.length > 10 ? '${displayName.substring(0, 10)}...' : displayName,
                style: getBoldStyle(
                  fontSize: FontSize.s14,
                  color: ColorManager.white,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: AppHeight.s2),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    points.toString().replaceAllMapped(
                      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
                      (Match m) => '${m[1]},',
                    ),
                    style: getBoldStyle(
                      fontSize: FontSize.s14,
                      color: ColorManager.primaryLight,
                    ),
                  ),
                  SizedBox(width: AppWidth.s4),
                  Text(
                    "نقطة",
                    style: getRegularStyle(
                      fontSize: FontSize.s12,
                      color: ColorManager.white.withValues(alpha: 0.8),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
