import 'package:flutter/material.dart';
import '../../resources/color_manager.dart';
import '../../resources/values_manager.dart';
import '../../resources/style_manager.dart';
import '../../resources/font_manager.dart';

class ActivityStatisticsSection extends StatelessWidget {
  final int caravanParticipations;
  final int completedTrades;
  final int receivedAwards;
  final DateTime? joinDate;

  const ActivityStatisticsSection({
    super.key,
    required this.caravanParticipations,
    required this.completedTrades,
    required this.receivedAwards,
    this.joinDate,
  });

  String _formatJoinDate(DateTime? date) {
    if (date == null) return 'يناير 2023';
    final months = [
      'يناير', 'فبراير', 'مارس', 'أبريل', 'مايو', 'يونيو',
      'يوليو', 'أغسطس', 'سبتمبر', 'أكتوبر', 'نوفمبر', 'ديسمبر'
    ];
    return '${months[date.month - 1]} ${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Title
        Padding(
          padding: EdgeInsets.symmetric(horizontal: AppWidth.s16),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(AppWidth.s8),
                decoration: BoxDecoration(
                  color: ColorManager.primaryLight.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(AppRadius.s8),
                ),
                child: Icon(
                  Icons.bar_chart_rounded,
                  color: ColorManager.primaryLight,
                  size: AppSize.s20,
                ),
              ),
              SizedBox(width: AppWidth.s8),
              Text(
                'إحصائيات النشاط',
                style: getBoldStyle(
                  fontSize: FontSize.s18,
                  color: ColorManager.white,
                ),
              ),
            ],
          ),
        ),
        
        SizedBox(height: AppHeight.s16),
        
        // Activity List
        Padding(
          padding: EdgeInsets.symmetric(horizontal: AppWidth.s16),
          child: Column(
            children: [
              _buildActivityItem(
                value: caravanParticipations.toString(),
                icon: Icons.groups_rounded,
                label: 'المشاركات في القوافل',
                iconColor: ColorManager.warning,
              ),
              SizedBox(height: AppHeight.s12),
              _buildActivityItem(
                value: completedTrades.toString(),
                icon: Icons.handshake_rounded,
                label: 'المقايضات المكتملة',
                iconColor: ColorManager.info,
              ),
              SizedBox(height: AppHeight.s12),
              _buildActivityItem(
                value: receivedAwards.toString(),
                icon: Icons.card_giftcard_rounded,
                label: 'الجوائز المستلمة',
                iconColor: ColorManager.success,
              ),
            ],
          ),
        ),
        
        SizedBox(height: AppHeight.s24),
        
        // Join Date
        Center(
          child: Text(
            'انضممت في ${_formatJoinDate(joinDate)}',
            style: getRegularStyle(
              fontSize: FontSize.s14,
              color: ColorManager.white.withValues(alpha: 0.6),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildActivityItem({
    required String value,
    required IconData icon,
    required String label,
    required Color iconColor,
  }) {
    return Container(
      padding: EdgeInsets.all(AppWidth.s16),
      decoration: BoxDecoration(
        color: ColorManager.secondaryDark,
        borderRadius: BorderRadius.circular(AppRadius.s12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Value
          Text(
            value,
            style: getBoldStyle(
              fontSize: FontSize.s20,
              color: ColorManager.white,
            ),
          ),
          
          // Icon and Label
          Row(
            children: [
              Container(
                width: AppWidth.s40,
                height: AppHeight.s40,
                decoration: BoxDecoration(
                  color: iconColor.withValues(alpha: 0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  color: iconColor,
                  size: AppSize.s20,
                ),
              ),
              SizedBox(width: AppWidth.s12),
              Text(
                label,
                style: getBoldStyle(
                  fontSize: FontSize.s16,
                  color: ColorManager.white,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}


