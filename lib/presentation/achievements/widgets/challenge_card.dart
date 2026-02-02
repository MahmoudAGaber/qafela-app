import 'package:flutter/material.dart';
import 'dart:ui';
import '../../resources/color_manager.dart';
import '../../resources/values_manager.dart';
import '../../resources/style_manager.dart';
import '../../resources/font_manager.dart';
import '../../../domain/models/model.dart';

class ChallengeCard extends StatelessWidget {
  final ChallengeM challenge;

  const ChallengeCard({
    super.key,
    required this.challenge,
  });

  @override
  Widget build(BuildContext context) {
    final progress = (challenge.currentProgress / challenge.targetProgress).clamp(0.0, 1.0);

    return Container(
      margin: EdgeInsets.only(bottom: AppHeight.s16),
      padding: EdgeInsets.all(AppWidth.s16),
      decoration: BoxDecoration(
        color: ColorManager.secondaryDark,
        borderRadius: BorderRadius.circular(AppRadius.s16),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title
                Text(
                  challenge.title,
                  style: getBoldStyle(
                    fontSize: FontSize.s18,
                    color: ColorManager.white,
                  ),
                ),
                
                SizedBox(height: AppHeight.s4),
                
                // Description
                Text(
                  challenge.description,
                  style: getRegularStyle(
                    fontSize: FontSize.s14,
                    color: ColorManager.white.withValues(alpha: 0.7),
                  ),
                ),
                
                SizedBox(height: AppHeight.s16),
                
                // Progress Label
                Text(
                  'التقدم',
                  style: getRegularStyle(
                    fontSize: FontSize.s12,
                    color: ColorManager.white.withValues(alpha: 0.6),
                  ),
                ),
                
                SizedBox(height: AppHeight.s8),
                
                // Progress Bar
                Row(
                  children: [
                    Text(
                      '${challenge.currentProgress}/${challenge.targetProgress}',
                      style: getBoldStyle(
                        fontSize: FontSize.s14,
                        color: ColorManager.primaryLight,
                      ),
                    ),
                    SizedBox(width: AppWidth.s12),
                    Expanded(
                      child: ClipRRect(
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
                    ),
                  ],
                ),
              ],
            ),
          ),
          
          SizedBox(width: AppWidth.s16),
          
          // Icon with Lock Overlay
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: AppWidth.s64,
                height: AppHeight.s64,
                decoration: BoxDecoration(
                  color: ColorManager.darkGrey.withValues(alpha: 0.5),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    challenge.icon,
                    style: TextStyle(fontSize: FontSize.s32),
                  ),
                ),
              ),
              
              // Lock Icon Overlay
              if (challenge.rewardLocked)
                Positioned(
                  top: -AppWidth.s4,
                  right: -AppWidth.s4,
                  child: Container(
                    width: AppWidth.s24,
                    height: AppHeight.s24,
                    decoration: BoxDecoration(
                      color: ColorManager.darkGrey,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: ColorManager.secondaryDark,
                        width: 2,
                      ),
                    ),
                    child: Icon(
                      Icons.lock,
                      color: ColorManager.white,
                      size: AppSize.s12,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}


