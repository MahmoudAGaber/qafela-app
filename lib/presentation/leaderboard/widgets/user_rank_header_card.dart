import 'package:flutter/material.dart';
import '../../resources/color_manager.dart';
import '../../resources/values_manager.dart';
import '../../resources/style_manager.dart';
import '../../resources/font_manager.dart';

class UserRankHeaderCard extends StatelessWidget {
  final int userRank;
  final int totalPlayers; // For calculating percentage

  const UserRankHeaderCard({
    super.key,
    required this.userRank,
    this.totalPlayers = 1000, // Default value
  });

  @override
  Widget build(BuildContext context) {
    // Calculate percentage (top 5% example)
    final percentage = ((totalPlayers - userRank) / totalPlayers * 100).clamp(0, 100);
    final isTop5Percent = percentage >= 95;
    final progressValue = percentage / 100;

    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: AppWidth.s16,
        vertical: AppHeight.s8,
      ),
      padding: EdgeInsets.all(AppWidth.s16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            ColorManager.primaryLight, // Light gold at top
            ColorManager.primary, // Darker gold at bottom
          ],
        ),
        borderRadius: BorderRadius.circular(AppRadius.s16),
        boxShadow: [
          BoxShadow(
            color: ColorManager.shadowDark,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Trophy Icon - Smaller
          Container(
            width: AppWidth.s40,
            height: AppHeight.s40,
            decoration: BoxDecoration(
              color: ColorManager.white.withValues(alpha: 0.2),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.emoji_events_rounded,
              color: ColorManager.white,
              size: AppSize.s20,
            ),
          ),
          
          SizedBox(height: AppHeight.s8),
          
          // "في الترتيب العام" Text - Smaller
          Text(
            'في الترتيب العام',
            style: getRegularStyle(
              fontSize: FontSize.s12,
              color: ColorManager.white,
            ),
          ),
          
          SizedBox(height: AppHeight.s4),
          
          // Rank Number - Smaller
          Text(
            '$userRank',
            style: getBoldStyle(
              fontSize: FontSize.s24,
              color: ColorManager.secondaryDark, // Dark brown/black
            ),
          ),
          
          SizedBox(height: AppHeight.s8),
          
          // Progress Bar - Smaller
          Container(
            height: AppHeight.s4,
            decoration: BoxDecoration(
              color: ColorManager.white.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(AppRadius.s2),
            ),
            child: FractionallySizedBox(
              alignment: Alignment.centerRight,
              widthFactor: progressValue.clamp(0.0, 1.0),
              child: Container(
                decoration: BoxDecoration(
                  color: ColorManager.white,
                  borderRadius: BorderRadius.circular(AppRadius.s2),
                ),
              ),
            ),
          ),
          
          SizedBox(height: AppHeight.s8),
          
          // Achievement Text - Smaller
          Text(
            isTop5Percent 
                ? 'أنت ضمن أفضل 5% من اللاعبين!'
                : 'استمر في التقدم!',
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

