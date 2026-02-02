import 'package:flutter/material.dart';
import '../../resources/color_manager.dart';
import '../../resources/values_manager.dart';
import '../../resources/style_manager.dart';
import '../../resources/font_manager.dart';
import '../../../domain/models/model.dart';

class RewardCard extends StatelessWidget {
  final LevelRewardM reward;

  const RewardCard({
    super.key,
    required this.reward,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppWidth.s140,
      padding: EdgeInsets.all(AppWidth.s16),
      decoration: BoxDecoration(
        color: ColorManager.secondaryDark,
        borderRadius: BorderRadius.circular(AppRadius.s16),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Icon
          if (reward.icon != null)
            Text(
              reward.icon!,
              style: TextStyle(fontSize: FontSize.s32),
            ),
          
          SizedBox(height: AppHeight.s8),
          
          // Title
          Text(
            reward.name,
            style: getBoldStyle(
              fontSize: FontSize.s16,
              color: ColorManager.white,
            ),
            textAlign: TextAlign.center,
          ),
          
          SizedBox(height: AppHeight.s4),
          
          // Type/Value info
          Text(
            reward.type == 'badge' ? 'شارة' : 
            reward.type == 'dinar' ? '${reward.value} دينار' :
            reward.type == 'points' ? '${reward.value} نقطة' :
            reward.type == 'item' ? 'عنصر حصري' : '',
            style: getRegularStyle(
              fontSize: FontSize.s12,
              color: ColorManager.white.withValues(alpha: 0.6),
            ),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}


