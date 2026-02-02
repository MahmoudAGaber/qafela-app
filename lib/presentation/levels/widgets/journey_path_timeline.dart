import 'package:flutter/material.dart';
import 'dart:ui';
import '../../resources/color_manager.dart';
import '../../resources/values_manager.dart';
import '../../resources/style_manager.dart';
import '../../resources/font_manager.dart';
import '../../../domain/models/model.dart';

class JourneyPathTimeline extends StatelessWidget {
  final List<LevelM> levels;
  final int currentLevel;

  const JourneyPathTimeline({
    super.key,
    required this.levels,
    required this.currentLevel,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final padding = AppWidth.s16 * 2; // Left and right padding
    final spacing = AppWidth.s16; // Space between items
    final itemWidth = (screenWidth - padding - spacing) / 2;

    return Wrap(
      spacing: spacing,
      runSpacing: AppHeight.s16,
      children: levels.map((level) {
        return SizedBox(
          width: itemWidth,
          child: _buildLevelCard(level),
        );
      }).toList(),
    );
  }

  Widget _buildLevelCard(LevelM level) {
    final isCurrent = level.isCurrent;
    final isCompleted = level.isCompleted;
    final isLocked = level.isLocked;

    return Stack(
      children: [
        Container(
          padding: EdgeInsets.all(AppWidth.s16),
          decoration: BoxDecoration(
            color: isCurrent
                ? ColorManager.secondaryDark.withValues(alpha: 0.8)
                : ColorManager.secondaryDark,
            borderRadius: BorderRadius.circular(AppRadius.s16),
            border: isCurrent
                ? Border.all(
                    color: ColorManager.primaryLight,
                    width: 2,
                  )
                : null,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Level Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: AppWidth.s8,
                      vertical: AppHeight.s4,
                    ),
                    decoration: BoxDecoration(
                      color: isCurrent
                          ? ColorManager.primaryLight
                          : ColorManager.secondaryDark,
                      borderRadius: BorderRadius.circular(AppRadius.s6),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'المستوى ${level.level}',
                          style: getBoldStyle(
                            fontSize: FontSize.s12,
                            color: isCurrent
                                ? ColorManager.secondaryDark
                                : (isLocked
                                    ? ColorManager.white.withValues(alpha: 0.5)
                                    : ColorManager.primaryLight),
                          ),
                        ),
                        if (isCurrent) ...[
                          SizedBox(width: AppWidth.s4),
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: AppWidth.s6,
                              vertical: AppHeight.s2,
                            ),
                            decoration: BoxDecoration(
                              color: ColorManager.secondaryDark,
                              borderRadius: BorderRadius.circular(AppRadius.s4),
                            ),
                            child: Text(
                              'الحالي',
                              style: getBoldStyle(
                                fontSize: FontSize.s8,
                                color: ColorManager.primaryLight,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  
                  // Status Icon
                  Container(
                    width: AppWidth.s32,
                    height: AppHeight.s32,
                    decoration: BoxDecoration(
                      color: isCompleted
                          ? ColorManager.primaryLight
                          : isCurrent
                              ? ColorManager.primaryLight
                              : ColorManager.darkGrey,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      isCompleted
                          ? Icons.check
                          : isCurrent
                              ? Icons.explore
                              : Icons.lock,
                      color: ColorManager.white,
                      size: AppSize.s16,
                    ),
                  ),
                ],
              ),
              
              SizedBox(height: AppHeight.s12),
              
              // Points Range
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppWidth.s8,
                  vertical: AppHeight.s4,
                ),
                decoration: BoxDecoration(
                  color: ColorManager.primaryLight.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(AppRadius.s6),
                ),
                child: Text(
                  level.level == 1
                      ? '${level.xpRequired} XP'
                      : level.level == 10
                          ? '${level.xpRequired}+ XP'
                          : '${level.xpRequired} XP',
                  style: getRegularStyle(
                    fontSize: FontSize.s11,
                    color: isLocked
                        ? ColorManager.white.withValues(alpha: 0.5)
                        : ColorManager.primaryLight,
                  ),
                ),
              ),
              
              SizedBox(height: AppHeight.s8),
              
              // Level Title
              Text(
                level.title,
                style: getBoldStyle(
                  fontSize: FontSize.s16,
                  color: isLocked
                      ? ColorManager.white.withValues(alpha: 0.5)
                      : ColorManager.primaryLight,
                ),
              ),
              
            ],
          ),
        ),
        
        // Blur overlay for locked levels
        if (isLocked)
          Positioned.fill(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.s16),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 3, sigmaY: 3),
                child: Container(
                  color: ColorManager.black.withValues(alpha: 0.3),
                  child: Center(
                    child: Container(
                      padding: EdgeInsets.all(AppWidth.s12),
                      decoration: BoxDecoration(
                        color: ColorManager.darkGrey.withValues(alpha: 0.8),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.lock,
                        color: ColorManager.white,
                        size: AppSize.s24,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
