import 'package:flutter/material.dart';
import '../../resources/color_manager.dart';
import '../../resources/values_manager.dart';
import '../../resources/style_manager.dart';
import '../../resources/font_manager.dart';
import '../../../domain/models/model.dart';

class CurrentLevelCard extends StatelessWidget {
  final LevelM currentLevel;
  final int currentPoints;

  const CurrentLevelCard({
    super.key,
    required this.currentLevel,
    required this.currentPoints,
  });

  @override
  Widget build(BuildContext context) {
    // Calculate progress using XP
    final currentLevelXP = currentLevel.xpRequired;
    final nextLevelXP = currentLevel.level < 10 
        ? currentLevelXP + 1000 // Approximate next level XP (will be calculated properly)
        : currentLevelXP;
    final totalXP = currentPoints; // This should be total XP
    
    final progress = nextLevelXP > currentLevelXP
        ? ((totalXP - currentLevelXP) / (nextLevelXP - currentLevelXP))
            .clamp(0.0, 1.0)
        : 1.0;
    final remainingXP = (nextLevelXP - totalXP).clamp(0, nextLevelXP - currentLevelXP);

    return Container(
      padding: EdgeInsets.all(AppWidth.s24),
      decoration: BoxDecoration(
        color: ColorManager.secondaryDark,
        borderRadius: BorderRadius.circular(AppRadius.s20),
      ),
      child: Column(
        children: [
          // Current Level Title
          Text(
            'المستوى الحالي',
            style: getRegularStyle(
              fontSize: FontSize.s14,
              color: ColorManager.primaryLight,
            ),
          ),
          
          SizedBox(height: AppHeight.s8),
          
          // Level Number
          Text(
            '${currentLevel.level}',
            style: getBoldStyle(
              fontSize: FontSize.s48,
              color: ColorManager.primaryLight,
            ),
          ),
          
          SizedBox(height: AppHeight.s8),
          
          // Level Title
          Text(
            currentLevel.title,
            style: getBoldStyle(
              fontSize: FontSize.s24,
              color: ColorManager.white,
            ),
          ),
          
          SizedBox(height: AppHeight.s24),
          
          // Points and Progress
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${totalXP.toString().replaceAllMapped(
                  RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
                  (Match m) => '${m[1]},',
                )} XP',
                style: getBoldStyle(
                  fontSize: FontSize.s16,
                  color: ColorManager.primaryLight,
                ),
              ),
              Text(
                'من ${nextLevelXP.toString().replaceAllMapped(
                  RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
                  (Match m) => '${m[1]},',
                )}',
                style: getRegularStyle(
                  fontSize: FontSize.s14,
                  color: ColorManager.white.withValues(alpha: 0.6),
                ),
              ),
            ],
          ),
          
          SizedBox(height: AppHeight.s12),
          
          // Progress Bar
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.s4),
            child: Container(
              height: AppHeight.s8,
              decoration: BoxDecoration(
                color: ColorManager.darkGrey.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(AppRadius.s4),
              ),
              child: Stack(
                children: [
                  FractionallySizedBox(
                    alignment: Alignment.centerRight,
                    widthFactor: progress,
                    child: Container(
                      decoration: BoxDecoration(
                        color: ColorManager.primaryLight,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          SizedBox(height: AppHeight.s12),
          
          // Remaining Points
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: AppWidth.s16,
              vertical: AppHeight.s8,
            ),
            decoration: BoxDecoration(
              color: ColorManager.primaryLight.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(AppRadius.s12),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.emoji_events_rounded,
                  color: ColorManager.primaryLight,
                  size: AppSize.s20,
                ),
                SizedBox(width: AppWidth.s8),
                Text(
                  'باقي ${remainingXP.toString().replaceAllMapped(
                    RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
                    (Match m) => '${m[1]},',
                  )} XP للوصول للمستوى التالي',
                  style: getRegularStyle(
                    fontSize: FontSize.s12,
                    color: ColorManager.white,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


