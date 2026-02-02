import 'package:flutter/material.dart';
import 'dart:ui' show ImageFilter;
import '../../resources/color_manager.dart';
import '../../resources/values_manager.dart';
import '../../resources/style_manager.dart';
import '../../resources/font_manager.dart';
import '../../../domain/models/model.dart';

class VerticalLevelTimeline extends StatelessWidget {
  final List<LevelM> levels;
  final int currentLevel;

  const VerticalLevelTimeline({
    super.key,
    required this.levels,
    required this.currentLevel,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // Filter out level 1 and reverse order (show from top to bottom: 5, 4, 3, 2, 1)
    final displayLevels = levels.where((l) => l.level > 1).toList().reversed.toList();
    
    return Container(
      padding: EdgeInsets.symmetric(horizontal: AppWidth.s16, vertical: AppHeight.s32),
      child: Stack(
        children: [
          // Central Winding Line - gradient with fade
          Positioned.fill(
            child: Center(
              child: Container(
                width: 0.5,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      ColorManager.primary.withValues(alpha: 0.3),
                      ColorManager.primary.withValues(alpha: 0.3),
                      Colors.transparent,
                    ],
                    stops: const [0.0, 0.1, 0.9, 1.0],
                  ),
                ),
              ),
            ),
          ),
          
          // Level Items
          Column(
            children: [
              // Level Items (from top to bottom: highest to lowest)
              ...displayLevels.asMap().entries.map((entry) {
                final index = entry.key;
                final level = entry.value;
                final isLast = index == displayLevels.length - 1;
                final isCurrent = level.level == currentLevel;
                final isCompleted = level.level < currentLevel;
                final isLocked = level.level > currentLevel;

                return Column(
                  children: [
                    _buildLevelItem(context, theme, level, isCurrent, isCompleted, isLocked),
                    
                    // Spacing between items
                    if (!isLast) SizedBox(height: AppHeight.s48),
                  ],
                );
              }).toList(),
              
              // Starting Point (Level 1)
              SizedBox(height: AppHeight.s48),
              _buildStartingPoint(context, theme),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStartingPoint(BuildContext context, ThemeData theme) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Left side - Text
        Expanded(
          child: Container(
            padding: EdgeInsets.only(left: AppWidth.s8),
            child: Align(
              alignment: Alignment.centerRight,
              child: Text(
                'البداية',
                style: getBoldStyle(
                  fontSize: FontSize.s14,
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.4),
                ),
              ),
            ),
          ),
        ),
        
        SizedBox(width: AppWidth.s16),
        
        // Center - Icon
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: theme.scaffoldBackgroundColor,
            border: Border.all(
              color: ColorManager.primary.withValues(alpha: 0.2),
              width: 1,
            ),
          ),
          child: Icon(
            Icons.flag_rounded,
            color: ColorManager.primary.withValues(alpha: 0.5),
            size: 20,
          ),
        ),
        
        SizedBox(width: AppWidth.s16),
        
        // Right side - Label
        Expanded(
          child: Container(
            padding: EdgeInsets.only(right: AppWidth.s8),
            child: Text(
              'نقطة الانطلاق',
              style: getRegularStyle(
                fontSize: FontSize.s10,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.4),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLevelItem(
    BuildContext context,
    ThemeData theme,
    LevelM level,
    bool isCurrent,
    bool isCompleted,
    bool isLocked,
  ) {
    // Get icon for level
    final icon = _getLevelIcon(level.level);
    
    // Get reward info (first reward)
    final reward = level.rewards.isNotEmpty ? level.rewards.first : null;
    final rewardTitle = reward?.name ?? 'مكافأة حصرية';

    // Opacity based on status
    final opacity = isCurrent ? 1.0 : (isCompleted ? 0.8 : 0.6);

    return Opacity(
      opacity: opacity,
      child: Stack(
        children: [
          // Active Glow Background for current level
          if (isCurrent)
            Positioned.fill(
              child: Center(
                child: Container(
                  width: double.infinity,
                  height: 128,
                  decoration: BoxDecoration(
                    color: ColorManager.primary.withValues(alpha: 0.05),
                    shape: BoxShape.rectangle,
                    borderRadius: BorderRadius.circular(9999),
                  ),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 32, sigmaY: 32),
                    child: Container(color: Colors.transparent),
                  ),
                ),
              ),
            ),
          
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Left side - Level Info
              Expanded(
                child: Container(
                  padding: EdgeInsets.only(left: AppWidth.s8, top: isCurrent ? AppHeight.s24 : 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      if (isCurrent)
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: AppWidth.s8,
                            vertical: AppHeight.s2,
                          ),
                          decoration: BoxDecoration(
                            color: ColorManager.primary.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(9999),
                            border: Border.all(
                              color: ColorManager.primary.withValues(alpha: 0.2),
                              width: 1,
                            ),
                          ),
                          child: Text(
                            'المستوى الحالي',
                            style: getBoldStyle(
                              fontSize: FontSize.s10,
                              color: ColorManager.primary,
                            ),
                          ),
                        )
                      else
                        Text(
                          'المستوى ${level.level}',
                          style: getBoldStyle(
                            fontSize: FontSize.s12,
                            color: isCompleted 
                                ? ColorManager.primary 
                                : theme.colorScheme.onSurface.withValues(alpha: 0.7),
                          ),
                        ),
                      SizedBox(height: AppHeight.s4),
                      Text(
                        level.title,
                        style: getBoldStyle(
                          fontSize: isCurrent ? FontSize.s20 : FontSize.s18,
                          color: theme.colorScheme.onSurface,
                        ),
                      ),
                      SizedBox(height: AppHeight.s4),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: AppWidth.s8,
                          vertical: AppHeight.s4,
                        ),
                        decoration: BoxDecoration(
                          color: isCurrent
                              ? ColorManager.primary.withValues(alpha: 0.1)
                              : Colors.white.withValues(alpha: 0.05),
                          borderRadius: BorderRadius.circular(4),
                          border: Border.all(
                            color: isCurrent
                                ? ColorManager.primary.withValues(alpha: 0.2)
                                : Colors.white.withValues(alpha: 0.05),
                            width: 1,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              isLocked ? Icons.lock : Icons.bolt_rounded,
                              size: 12,
                              color: isCurrent 
                                  ? ColorManager.primary 
                                  : theme.colorScheme.onSurface.withValues(alpha: 0.7),
                            ),
                            SizedBox(width: AppWidth.s4),
                            Text(
                              '${level.xpRequired.toString().replaceAllMapped(
                                RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
                                (Match m) => '${m[1]},',
                              )} XP',
                              style: getRegularStyle(
                                fontSize: FontSize.s10,
                                color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              
              SizedBox(width: AppWidth.s16),
              
              // Center - Icon Node
              Stack(
                children: [
                  // Glow for current level
                  if (isCurrent)
                    Container(
                      width: 64,
                      height: 64,
                      decoration: BoxDecoration(
                        shape: BoxShape.rectangle,
                        borderRadius: BorderRadius.circular(16),
                        color: ColorManager.primary.withValues(alpha: 0.4),
                        boxShadow: [
                          BoxShadow(
                            color: ColorManager.primary.withValues(alpha: 0.3),
                            blurRadius: 15,
                            spreadRadius: 0,
                          ),
                        ],
                      ),
                    ),
                  
                  // Icon container
                  Container(
                    width: isCurrent ? 64 : 48,
                    height: isCurrent ? 64 : 48,
                    decoration: BoxDecoration(
                      shape: BoxShape.rectangle,
                      borderRadius: BorderRadius.circular(isCurrent ? 16 : 12),
                      gradient: isCurrent
                          ? LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                ColorManager.secondaryDark,
                                theme.scaffoldBackgroundColor,
                              ],
                            )
                          : null,
                      color: isCurrent ? null : theme.scaffoldBackgroundColor,
                      border: Border.all(
                        color: isCurrent
                            ? ColorManager.primary
                            : (isCompleted
                                ? ColorManager.primary.withValues(alpha: 0.5)
                                : Colors.white.withValues(alpha: 0.1)),
                        width: isCurrent ? 2 : 1,
                      ),
                      boxShadow: isCurrent
                          ? [
                              BoxShadow(
                                color: ColorManager.primary.withValues(alpha: 0.3),
                                blurRadius: 15,
                                spreadRadius: 0,
                              ),
                            ]
                          : null,
                    ),
                    child: Icon(
                      icon,
                      color: isCurrent
                          ? ColorManager.primary
                          : (isCompleted
                              ? ColorManager.primary
                              : theme.colorScheme.onSurface.withValues(alpha: 0.6)),
                      size: isCurrent ? 32 : 24,
                    ),
                  ),
                  
                  // Current Indicator Dot
                  if (isCurrent)
                    Positioned(
                      bottom: -4,
                      right: -4,
                      child: Container(
                        width: 16,
                        height: 16,
                        decoration: BoxDecoration(
                          color: ColorManager.primary,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: theme.scaffoldBackgroundColor,
                            width: 2,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              
              SizedBox(width: AppWidth.s16),
              
              // Right side - Reward Card
              Expanded(
                child: Container(
                  padding: EdgeInsets.only(right: AppWidth.s8),
                  child: Container(
                    padding: EdgeInsets.all(AppWidth.s8),
                    decoration: BoxDecoration(
                      gradient: isCurrent
                          ? LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                ColorManager.primary.withValues(alpha: 0.2),
                                Colors.transparent,
                              ],
                            )
                          : null,
                      color: isCurrent 
                          ? null 
                          : ColorManager.secondaryDark.withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: isCurrent
                            ? ColorManager.primary.withValues(alpha: 0.3)
                            : Colors.white.withValues(alpha: 0.05),
                        width: 1,
                      ),
                      boxShadow: isCurrent
                          ? [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.2),
                                blurRadius: 10,
                                spreadRadius: 0,
                              ),
                            ]
                          : null,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          isCurrent && !isLocked ? 'تم الفتح' : 'مكافأة حصرية',
                          style: getRegularStyle(
                            fontSize: FontSize.s10,
                            color: isCurrent
                                ? ColorManager.primary
                                : theme.colorScheme.onSurface.withValues(alpha: 0.7),
                          ),
                        ),
                        SizedBox(height: AppHeight.s2),
                        Row(
                          children: [
                            Icon(
                              isCurrent && !isLocked
                                  ? Icons.verified
                                  : _getRewardIcon(reward?.type ?? 'exclusive'),
                              size: 14,
                              color: isCurrent
                                  ? ColorManager.primary
                                  : theme.colorScheme.onSurface.withValues(alpha: 0.7),
                            ),
                            SizedBox(width: AppWidth.s4),
                            Expanded(
                              child: Text(
                                rewardTitle,
                                style: getBoldStyle(
                                  fontSize: isCurrent ? FontSize.s13 : FontSize.s12,
                                  color: theme.colorScheme.onSurface,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  IconData _getLevelIcon(int level) {
    switch (level) {
      case 1:
        return Icons.flag_rounded;
      case 2:
        return Icons.explore_rounded; // Compass/Explore
      case 3:
        return Icons.flight_rounded; // Flight/Falcon
      case 4:
        return Icons.shield_rounded; // Shield/Knight (or Icons.person for shield_person)
      case 5:
        return Icons.workspace_premium_rounded; // Crown
      default:
        return Icons.star_rounded;
    }
  }

  IconData _getRewardIcon(String? type) {
    switch (type) {
      case 'discount':
        return Icons.percent_rounded;
      case 'shipping':
        return Icons.local_shipping_rounded;
      case 'bonus':
        return Icons.star_rounded;
      case 'exclusive':
        return Icons.card_giftcard_rounded;
      default:
        return Icons.card_giftcard_rounded;
    }
  }
}
