import 'package:flutter/material.dart';
import '../../resources/color_manager.dart';
import '../../resources/values_manager.dart';
import '../../resources/style_manager.dart';
import '../../resources/font_manager.dart';
import '../../../domain/models/model.dart';
import '../../common/cached_network_image_widget.dart';
import '../../../app/extenstion.dart';

class ActivityItem extends StatelessWidget {
  final ActivityM activity;

  const ActivityItem({
    super.key,
    required this.activity,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Container(
      margin: EdgeInsets.only(bottom: AppHeight.s12),
      padding: EdgeInsets.all(AppWidth.s16),
      decoration: BoxDecoration(
        color: ColorManager.secondaryDark,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Right side - Icon
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: ColorManager.secondaryDark,
            ),
            child: _buildLeadingVisual(theme),
          ),
          
          SizedBox(width: AppWidth.s16),
          
          // Center - Text content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  activity.title,
                  style: getBoldStyle(
                    fontSize: FontSize.s14,
                    color: theme.colorScheme.onSurface,
                  ),
                ),
                SizedBox(height: AppHeight.s4),
                Text(
                  activity.subtitle,
                  style: getRegularStyle(
                    fontSize: FontSize.s11,
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                  ),
                  textDirection: TextDirection.rtl,
                  textAlign: TextAlign.right,
                ),
              ],
            ),
          ),
          
          SizedBox(width: AppWidth.s16),
          
          // Left side - Points and time
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              if (activity.pointsChange != null)
                Text(
                  activity.pointsChange!,
                  style: getBoldStyle(
                    fontSize: FontSize.s16,
                    color: activity.pointsChange!.startsWith('+')
                        ? ColorManager.primary
                        : activity.pointsChange == '--'
                            ? theme.colorScheme.onSurface.withValues(alpha: 0.5)
                            : theme.colorScheme.onSurface,
                  ),
                )
              else
                // For items without points, show special icon
                Icon(
                  Icons.diamond,
                  color: Colors.purple,
                  size: 16,
                ),
              SizedBox(height: AppHeight.s4),
              Text(
                _formatTimestamp(activity.timestamp),
                style: getRegularStyle(
                  fontSize: FontSize.s11,
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  IconData _getIconData(String iconType) {
    switch (iconType) {
      case 'shopping_bag':
        return Icons.shopping_bag_rounded;
      case 'explore':
        return Icons.explore_rounded;
      case 'handshake':
        return Icons.handshake_rounded;
      case 'calendar':
        return Icons.calendar_today_rounded;
      case 'treasure':
        return Icons.inventory_2_rounded;
      default:
        return Icons.notifications_rounded;
    }
  }

  Color _getIconColor(String colorType, ThemeData theme) {
    switch (colorType) {
      case 'primary':
        return ColorManager.primary;
      case 'purple':
        return Colors.purple;
      case 'brown':
        return Colors.brown.shade300;
      default:
        return theme.colorScheme.onSurface;
    }
  }

  Widget _buildLeadingVisual(ThemeData theme) {
    final imageUrl = activity.imageUrl?.toNetworkImageUrl();
    if (imageUrl != null && imageUrl.isNotEmpty) {
      return CachedNetworkImageRounded(
        imageUrl: imageUrl,
        width: 48,
        height: 48,
        borderRadius: 24,
        fit: BoxFit.cover,
      );
    }
    return Icon(
      _getIconData(activity.icon ?? ''),
      color: _getIconColor(activity.color ?? 'white', theme),
      size: 24,
    );
  }

  String _formatTimestamp(DateTime timestamp) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final activityDate = DateTime(timestamp.year, timestamp.month, timestamp.day);

    if (activityDate == today) {
      // Show "منذ X د" (X minutes ago) or time if it's today
      final difference = now.difference(timestamp);
      if (difference.inMinutes < 60) {
        return 'منذ ${difference.inMinutes} د';
      } else {
        // Show time for today
        final hour = timestamp.hour;
        final minute = timestamp.minute;
        final period = hour >= 12 ? 'م' : 'ص';
        final displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
        return '${displayHour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')} $period';
      }
    } else if (activityDate == yesterday) {
      // Show time for yesterday
      final hour = timestamp.hour;
      final minute = timestamp.minute;
      final period = hour >= 12 ? 'م' : 'ص';
      final displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
      return '${displayHour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')} $period';
    } else {
      // Show date
      return '${timestamp.day}/${timestamp.month}/${timestamp.year}';
    }
  }
}




