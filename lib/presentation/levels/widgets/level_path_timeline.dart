import 'package:flutter/material.dart';
import '../../resources/color_manager.dart';
import '../../resources/values_manager.dart';
import '../../resources/style_manager.dart';
import '../../resources/font_manager.dart';
import '../../../domain/models/model.dart';

class LevelPathTimeline extends StatelessWidget {
  final List<LevelM> levels;
  final int currentLevel;

  const LevelPathTimeline({
    super.key,
    required this.levels,
    required this.currentLevel,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // Get only future levels (levels after current)
    final futureLevels = levels.where((l) => l.level > currentLevel).toList();
    
    return Stack(
      children: [
        // Vertical light brown timeline
        Positioned(
          left: AppWidth.s20,
          top: 0,
          bottom: 0,
          child: Container(
            width: 2,
            decoration: BoxDecoration(
              color: ColorManager.primaryLight.withValues(alpha: 0.4),
              borderRadius: BorderRadius.circular(1),
            ),
          ),
        ),
        
        // Level items
        Padding(
          padding: EdgeInsets.only(left: AppWidth.s40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: futureLevels.map((level) {
              return Padding(
                padding: EdgeInsets.only(bottom: AppHeight.s32),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Level Card
                    Expanded(
                      child: _buildLevelCard(context, theme, level),
                    ),
                    
                    SizedBox(width: AppWidth.s16),
                    
                    // Circular Icon on timeline
                    Container(
                      margin: EdgeInsets.only(top: AppHeight.s8),
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: ColorManager.secondaryDark,
                        border: Border.all(
                          color: ColorManager.primary.withValues(alpha: 0.3),
                          width: 2,
                        ),
                      ),
                      child: Icon(
                        _getLevelIcon(level.level),
                        color: theme.colorScheme.onSurface.withValues(alpha: 0.8),
                        size: 24,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildLevelCard(BuildContext context, ThemeData theme, LevelM level) {
    final reward = level.rewards.isNotEmpty ? level.rewards.first : null;
    final rewardTitle = reward?.name ?? 'مكافأة حصرية';

    return Container(
      padding: EdgeInsets.all(AppWidth.s16),
      decoration: BoxDecoration(
        color: ColorManager.secondaryDark,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Lock icon and points requirement
          Row(
            children: [
              Icon(
                Icons.lock,
                color: ColorManager.primary,
                size: 20,
              ),
              SizedBox(width: AppWidth.s8),
              Text(
                '${level.xpRequired.toString().replaceAllMapped(
                  RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
                  (Match m) => '${m[1]},',
                )} XP',
                style: getBoldStyle(
                  fontSize: FontSize.s14,
                  color: ColorManager.primary,
                ),
              ),
            ],
          ),
          
          SizedBox(height: AppHeight.s12),
          
          // Level Name - Large white bold text
          Text(
            level.title,
            style: getBoldStyle(
              fontSize: FontSize.s20,
              color: theme.colorScheme.onSurface,
            ),
          ),
          
          SizedBox(height: AppHeight.s12),
          
          // Reward Card
          Container(
            padding: EdgeInsets.all(AppWidth.s12),
            decoration: BoxDecoration(
              color: theme.scaffoldBackgroundColor.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Icon(
                  _getRewardIcon(reward?.type ?? 'exclusive'),
                  color: ColorManager.primary,
                  size: 20,
                ),
                SizedBox(width: AppWidth.s8),
                Expanded(
                  child: Text(
                    'مكافأة: $rewardTitle',
                    style: getRegularStyle(
                      fontSize: FontSize.s13,
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                ),
              ],
            ),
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
        return Icons.explore_rounded;
      case 3:
        return Icons.flight_rounded;
      case 4:
        return Icons.shield_rounded;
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

