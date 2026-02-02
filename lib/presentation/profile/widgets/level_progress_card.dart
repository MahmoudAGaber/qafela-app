import 'package:flutter/material.dart';
import '../../resources/color_manager.dart';
import '../../resources/values_manager.dart';
import '../../resources/style_manager.dart';
import '../../resources/font_manager.dart';

class LevelProgressCard extends StatelessWidget {
  final int currentLevel;
  final int currentXP;
  final int nextLevelXP;
  final int totalXP;
  final String levelTitle;

  const LevelProgressCard({
    super.key,
    required this.currentLevel,
    required this.currentXP,
    required this.nextLevelXP,
    required this.totalXP,
    required this.levelTitle,
  });

  @override
  Widget build(BuildContext context) {
    // Progress is current XP out of the XP needed for next level
    final progress = (currentXP / nextLevelXP).clamp(0.0, 1.0);
    final remainingXP = (nextLevelXP - currentXP).clamp(0, nextLevelXP);

    return Container(
      margin: EdgeInsets.symmetric(horizontal: AppWidth.s16),
      padding: EdgeInsets.all(AppWidth.s20),
      decoration: BoxDecoration(
        color: ColorManager.secondaryDark,
        borderRadius: BorderRadius.circular(AppRadius.s20),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Left: Level Badge and XP Target
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: AppWidth.s12,
                      vertical: AppHeight.s6,
                    ),
                    decoration: BoxDecoration(
                      color: ColorManager.secondaryDark,
                      border: Border.all(
                        color: ColorManager.primaryLight,
                        width: 1,
                      ),
                      borderRadius: BorderRadius.circular(AppRadius.s8),
                    ),
                    child: Text(
                      'المستوى $currentLevel',
                      style: getBoldStyle(
                        fontSize: FontSize.s12,
                        color: ColorManager.primaryLight,
                      ),
                    ),
                  ),
                  SizedBox(height: AppHeight.s12),
                  Text(
                    '${nextLevelXP.toString().replaceAllMapped(
                      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
                      (Match m) => '${m[1]},',
                    )} XP للوصول',
                    style: getBoldStyle(
                      fontSize: FontSize.s18,
                      color: ColorManager.white,
                    ),
                  ),
                ],
              ),
              
              // Right: Current Level Info
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'المستوى الحالي',
                    style: getRegularStyle(
                      fontSize: FontSize.s12,
                      color: ColorManager.white,
                    ),
                  ),
                  SizedBox(height: AppHeight.s8),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.verified,
                        color: ColorManager.primaryLight,
                        size: AppSize.s18,
                      ),
                      SizedBox(width: AppWidth.s6),
                      Text(
                        levelTitle,
                        style: getBoldStyle(
                          fontSize: FontSize.s16,
                          color: ColorManager.white,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: AppHeight.s8),
                  Text(
                    'XP ${currentXP.toString().replaceAllMapped(
                      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
                      (Match m) => '${m[1]},',
                    )}',
                    style: getRegularStyle(
                      fontSize: FontSize.s14,
                      color: ColorManager.white,
                    ),
                  ),
                ],
              ),
            ],
          ),
          
          SizedBox(height: AppHeight.s20),
          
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
                  // Progress fill (gold)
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
          
          // Remaining XP
          Text(
            'باقي ${remainingXP.toString().replaceAllMapped(
              RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
              (Match m) => '${m[1]},',
            )} XP للوصول للمستوى التالي',
            style: getRegularStyle(
              fontSize: FontSize.s12,
              color: ColorManager.white,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

