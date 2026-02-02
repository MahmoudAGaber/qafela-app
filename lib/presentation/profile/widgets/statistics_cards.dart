import 'package:flutter/material.dart';
import '../../resources/color_manager.dart';
import '../../resources/values_manager.dart';
import '../../resources/style_manager.dart';
import '../../resources/font_manager.dart';

class StatisticsCards extends StatelessWidget {
  final int goldenAwards;
  final int totalPoints;

  const StatisticsCards({
    super.key,
    required this.goldenAwards,
    required this.totalPoints,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _buildStatCard(
            icon: Icons.emoji_events_rounded,
            value: goldenAwards.toString(),
            label: 'الجوائز الذهبية',
            iconColor: ColorManager.primaryLight,
          ),
        ),
        SizedBox(width: AppWidth.s12),
        Expanded(
          child: _buildStatCard(
            icon: Icons.star_rounded,
            value: totalPoints.toString().replaceAllMapped(
              RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
              (Match m) => '${m[1]},',
            ),
            label: 'مجموع النقاط',
            iconColor: ColorManager.primaryLight,
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required String value,
    required String label,
    required Color iconColor,
  }) {
    return Container(
      padding: EdgeInsets.all(AppWidth.s20),
      decoration: BoxDecoration(
        color: ColorManager.secondaryDark,
        borderRadius: BorderRadius.circular(AppRadius.s16),
      ),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(AppWidth.s12),
            decoration: BoxDecoration(
              color: iconColor.withValues(alpha: 0.2),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: iconColor,
              size: AppSize.s32,
            ),
          ),
          SizedBox(height: AppHeight.s12),
          Text(
            value,
            style: getBoldStyle(
              fontSize: FontSize.s24,
              color: ColorManager.white,
            ),
          ),
          SizedBox(height: AppHeight.s4),
          Text(
            label,
            style: getRegularStyle(
              fontSize: FontSize.s12,
              color: ColorManager.white.withValues(alpha: 0.7),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}


