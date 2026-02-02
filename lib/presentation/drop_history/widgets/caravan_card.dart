import 'package:flutter/material.dart';
import '../../resources/color_manager.dart';
import '../../resources/values_manager.dart';
import '../../resources/style_manager.dart';
import '../../resources/font_manager.dart';
import '../../../domain/models/model.dart';

class CaravanCard extends StatelessWidget {
  final CaravanM caravan;
  final bool isExpanded;
  final VoidCallback onToggleExpand;

  const CaravanCard({
    super.key,
    required this.caravan,
    required this.isExpanded,
    required this.onToggleExpand,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Container(
      margin: EdgeInsets.only(bottom: AppHeight.s16),
      decoration: BoxDecoration(
        color: ColorManager.secondaryDark,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          // Header - Always visible
          InkWell(
            onTap: onToggleExpand,
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(12),
              bottom: Radius.circular(isExpanded ? 0 : 12),
            ),
            child: Padding(
              padding: EdgeInsets.all(AppWidth.s16),
              child: Row(
                children: [
                  // Icon
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: theme.scaffoldBackgroundColor,
                    ),
                    child: Icon(
                      _getIconData(caravan.icon),
                      color: theme.colorScheme.onSurface.withValues(alpha: 0.8),
                      size: 24,
                    ),
                  ),
                  
                  SizedBox(width: AppWidth.s16),
                  
                  // Title and date
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          caravan.name,
                          style: getBoldStyle(
                            fontSize: FontSize.s18,
                            color: theme.colorScheme.onSurface,
                          ),
                        ),
                        SizedBox(height: AppHeight.s4),
                        Text(
                          _formatDateTime(caravan.dateTime),
                          style: getRegularStyle(
                            fontSize: FontSize.s12,
                            color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  SizedBox(width: AppWidth.s12),
                  
                  // Status badge and expand icon
                  Column(
                    children: [
                      _getStatusBadge(caravan.status, theme),
                      SizedBox(height: AppHeight.s8),
                      Icon(
                        isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                        color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          
          // Expanded content
          if (isExpanded)
            Container(
              padding: EdgeInsets.all(AppWidth.s16),
              decoration: BoxDecoration(
                color: theme.scaffoldBackgroundColor.withValues(alpha: 0.5),
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(12),
                ),
              ),
              child: Column(
                children: [
                  // Joined status
                  if (caravan.userJoined)
                    Container(
                      padding: EdgeInsets.all(AppWidth.s12),
                      margin: EdgeInsets.only(bottom: AppHeight.s16),
                      decoration: BoxDecoration(
                        color: ColorManager.success.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: ColorManager.success.withValues(alpha: 0.3),
                          width: 1,
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.check_circle,
                            color: ColorManager.success,
                            size: 20,
                          ),
                          SizedBox(width: AppWidth.s8),
                          Text(
                            'لقد انضممت لهذه القافلة',
                            style: getBoldStyle(
                              fontSize: FontSize.s14,
                              color: ColorManager.success,
                            ),
                          ),
                        ],
                      ),
                    ),
                  
                  // Items
                  ...caravan.items.map((item) {
                    return Container(
                      margin: EdgeInsets.only(bottom: AppHeight.s12),
                      padding: EdgeInsets.all(AppWidth.s12),
                      decoration: BoxDecoration(
                        color: ColorManager.secondaryDark,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          // Item icon
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: ColorManager.primary.withValues(alpha: 0.1),
                            ),
                            child: Icon(
                              _getItemIcon(item.icon),
                              color: ColorManager.primary,
                              size: 20,
                            ),
                          ),
                          
                          SizedBox(width: AppWidth.s12),
                          
                          // Item info
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.name,
                                  style: getBoldStyle(
                                    fontSize: FontSize.s14,
                                    color: theme.colorScheme.onSurface,
                                  ),
                                ),
                                SizedBox(height: AppHeight.s4),
                                Text(
                                  '${item.points} نقطة',
                                  style: getRegularStyle(
                                    fontSize: FontSize.s12,
                                    color: ColorManager.primary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          
                          // Stock info
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: AppWidth.s8,
                              vertical: AppHeight.s4,
                            ),
                            decoration: BoxDecoration(
                              color: theme.scaffoldBackgroundColor.withValues(alpha: 0.5),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              'المخزون',
                              style: getRegularStyle(
                                fontSize: FontSize.s10,
                                color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                              ),
                            ),
                          ),
                          
                          SizedBox(width: AppWidth.s8),
                          
                          Text(
                            '${item.stock}/${item.maxStock}',
                            style: getBoldStyle(
                              fontSize: FontSize.s12,
                              color: theme.colorScheme.onSurface,
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ],
              ),
            ),
        ],
      ),
    );
  }

  IconData _getIconData(String iconType) {
    switch (iconType) {
      case 'sun':
        return Icons.wb_sunny_rounded;
      case 'moon':
        return Icons.nightlight_round;
      case 'hourglass':
        return Icons.hourglass_empty_rounded;
      case 'explore':
        return Icons.explore_rounded;
      default:
        return Icons.local_shipping_rounded;
    }
  }

  IconData _getItemIcon(String iconType) {
    switch (iconType) {
      case 'trophy':
        return Icons.emoji_events_rounded;
      case 'star':
        return Icons.star_rounded;
      case 'treasure':
        return Icons.inventory_2_rounded;
      default:
        return Icons.card_giftcard_rounded;
    }
  }

  Widget _getStatusBadge(String status, ThemeData theme) {
    String label;
    Color color;
    
    switch (status) {
      case 'active':
        label = 'نشطة';
        color = ColorManager.primary;
        break;
      case 'finished':
        label = 'منتهية';
        color = theme.colorScheme.onSurface.withValues(alpha: 0.5);
        break;
      case 'upcoming':
        label = 'قادمة';
        color = Colors.blue;
        break;
      default:
        label = status;
        color = theme.colorScheme.onSurface;
    }

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppWidth.s8,
        vertical: AppHeight.s4,
      ),
      decoration: BoxDecoration(
        color: status == 'upcoming'
            ? Colors.transparent
            : color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(6),
        border: status == 'upcoming'
            ? Border.all(color: color, width: 1)
            : null,
      ),
      child: Text(
        label,
        style: getBoldStyle(
          fontSize: FontSize.s11,
          color: color,
        ),
      ),
    );
  }

  String _formatDateTime(DateTime dateTime) {
    final monthNames = [
      'يناير', 'فبراير', 'مارس', 'أبريل', 'مايو', 'يونيو',
      'يوليو', 'أغسطس', 'سبتمبر', 'أكتوبر', 'نوفمبر', 'ديسمبر'
    ];
    
    final day = dateTime.day;
    final month = monthNames[dateTime.month - 1];
    final hour = dateTime.hour;
    final minute = dateTime.minute;
    final period = hour >= 12 ? 'م' : 'ص';
    final displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
    
    return '$day $month، ${displayHour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')} $period';
  }
}






