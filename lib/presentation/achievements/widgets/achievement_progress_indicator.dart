import 'package:flutter/material.dart';
import '../../resources/color_manager.dart';
import '../../resources/values_manager.dart';
import '../../resources/style_manager.dart';
import '../../resources/font_manager.dart';

class AchievementProgressIndicator extends StatelessWidget {
  final int completedCount;
  final int totalCount;

  const AchievementProgressIndicator({
    super.key,
    required this.completedCount,
    required this.totalCount,
  });

  @override
  Widget build(BuildContext context) {
    final progress = (completedCount / totalCount).clamp(0.0, 1.0);

    return Container(
      padding: EdgeInsets.all(AppWidth.s24),
      decoration: BoxDecoration(
        color: ColorManager.secondaryDark,
        borderRadius: BorderRadius.circular(AppRadius.s20),
      ),
      child: Column(
        children: [
          // Circular Progress
          SizedBox(
            width: AppWidth.s120,
            height: AppHeight.s120,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Background Circle
                SizedBox(
                  width: AppWidth.s120,
                  height: AppHeight.s120,
                  child: CircularProgressIndicator(
                    value: progress,
                    strokeWidth: 8,
                    backgroundColor: ColorManager.darkGrey.withValues(alpha: 0.3),
                    valueColor: AlwaysStoppedAnimation<Color>(ColorManager.primaryLight),
                  ),
                ),
                // Progress Text
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      completedCount.toString(),
                      style: getBoldStyle(
                        fontSize: FontSize.s32,
                        color: ColorManager.primaryLight,
                      ),
                    ),
                    Text(
                      '/ $totalCount',
                      style: getRegularStyle(
                        fontSize: FontSize.s16,
                        color: ColorManager.white.withValues(alpha: 0.6),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}







