import 'package:flutter/material.dart';
import '../../resources/color_manager.dart';
import '../../resources/values_manager.dart';
import '../../resources/style_manager.dart';
import '../../resources/font_manager.dart';
import '../../../domain/models/model.dart';

class AchievementCard extends StatelessWidget {
  final AchievementM achievement;

  const AchievementCard({
    super.key,
    required this.achievement,
  });

  String _formatDate(DateTime date) {
    final months = [
      'محرم', 'صفر', 'ربيع الأول', 'ربيع الثاني', 'جمادى الأولى', 'جمادى الثانية',
      'رجب', 'شعبان', 'رمضان', 'شوال', 'ذو القعدة', 'ذو الحجة'
    ];
    return '${date.day} ${months[date.month - 1]}';
  }

  @override
  Widget build(BuildContext context) {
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
          // Icon
          Container(
            width: AppWidth.s64,
            height: AppHeight.s64,
            decoration: BoxDecoration(
              color: ColorManager.darkGrey.withValues(alpha: 0.5),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                achievement.icon,
                style: TextStyle(fontSize: FontSize.s32),
              ),
            ),
          ),
          
          SizedBox(width: AppWidth.s16),
          
          // Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title
                Text(
                  achievement.title,
                  style: getBoldStyle(
                    fontSize: FontSize.s18,
                    color: ColorManager.white,
                  ),
                ),
                
                SizedBox(height: AppHeight.s4),
                
                // Description
                Text(
                  achievement.description,
                  style: getRegularStyle(
                    fontSize: FontSize.s14,
                    color: ColorManager.white.withValues(alpha: 0.7),
                  ),
                ),
                
                SizedBox(height: AppHeight.s8),
                
                // Points and Date
                Row(
                  children: [
                    Text(
                      '${achievement.pointsReward.toString().replaceAllMapped(
                        RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
                        (Match m) => '${m[1]},',
                      )} ⚡',
                      style: getBoldStyle(
                        fontSize: FontSize.s14,
                        color: ColorManager.primaryLight,
                      ),
                    ),
                    SizedBox(width: AppWidth.s16),
                    Icon(
                      Icons.check_circle,
                      color: ColorManager.success,
                      size: AppSize.s16,
                    ),
                    SizedBox(width: AppWidth.s4),
                    Text(
                      'تم الإنجاز في ${_formatDate(achievement.completedDate)}',
                      style: getRegularStyle(
                        fontSize: FontSize.s12,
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

