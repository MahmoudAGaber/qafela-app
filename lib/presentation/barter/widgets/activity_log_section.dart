import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../resources/color_manager.dart';
import '../../resources/font_manager.dart';
import '../../resources/style_manager.dart';
import '../../resources/values_manager.dart';
import '../viewModel/barter_bloc.dart';
import '../viewModel/barter_event.dart';
import '../viewModel/barter_state.dart';
import 'barter_item_icon.dart';

class ActivityLogSection extends StatelessWidget {
  final List<BarterHistoryM> history;
  final String filter;
  final int? maxItems;
  final VoidCallback? onViewAll;
  final bool showHeader;

  const ActivityLogSection({
    super.key,
    required this.history,
    required this.filter,
    this.maxItems,
    this.onViewAll,
    this.showHeader = true,
  });

  String _formatTimeAgo(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays > 0) {
      return 'منذ ${difference.inDays} يوم';
    } else if (difference.inHours > 0) {
      return 'منذ ${difference.inHours} ساعة';
    } else if (difference.inMinutes > 0) {
      return 'منذ ${difference.inMinutes} د';
    } else {
      return 'الآن';
    }
  }

  List<BarterHistoryM> _getFilteredHistory() {
    switch (filter) {
      case 'used':
        return history.where((h) => h.used).toList();
      case 'unused':
        return history.where((h) => !h.used).toList();
      default:
        return history;
    }
  }

  @override
  Widget build(BuildContext context) {
    final filteredHistory = _getFilteredHistory();
    final visibleHistory = maxItems == null
        ? filteredHistory
        : filteredHistory.take(maxItems!).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (showHeader)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (onViewAll != null)
                GestureDetector(
                  onTap: onViewAll,
                  child: Text(
                    'عرض الكل',
                    style: getBoldStyle(
                      fontSize: FontSize.s14,
                      color: ColorManager.primaryLight,
                    ),
                  ),
                )
              else
                const SizedBox.shrink(),
              Text(
                'سجل العمليات',
                style: getBoldStyle(
                  fontSize: FontSize.s20,
                  color: ColorManager.white,
                ),
              ),
            ],
          ),
        
        if (showHeader) SizedBox(height: AppHeight.s16),
        
        // Filter Buttons
        Row(
          children: [
            Expanded(
              child: _buildFilterButton(
                context,
                label: 'الكل',
                filter: 'all',
                isSelected: filter == 'all',
              ),
            ),
            SizedBox(width: AppWidth.s8),
            Expanded(
              child: _buildFilterButton(
                context,
                label: 'غير مستخدم',
                filter: 'unused',
                isSelected: filter == 'unused',
              ),
            ),
            SizedBox(width: AppWidth.s8),
            Expanded(
              child: _buildFilterButton(
                context,
                label: 'مستخدم',
                filter: 'used',
                isSelected: filter == 'used',
              ),
            ),
          ],
        ),
        
        SizedBox(height: AppHeight.s16),
        
        // History List
        ...visibleHistory.map((entry) => _buildHistoryEntry(context, entry)),
      ],
    );
  }

  Widget _buildFilterButton(
    BuildContext context, {
    required String label,
    required String filter,
    required bool isSelected,
  }) {
    return GestureDetector(
      onTap: () {
        context.read<BarterBloc>().add(BarterEvent.setFilter(filter));
      },
      child: Container(
        padding: EdgeInsets.symmetric(
          vertical: AppHeight.s12,
        ),
        decoration: BoxDecoration(
          color: isSelected
              ? ColorManager.primaryLight
              : ColorManager.secondaryDark,
          borderRadius: BorderRadius.circular(AppRadius.s12),
        ),
        child: Center(
          child: Text(
            label,
            style: getBoldStyle(
              fontSize: FontSize.s14,
              color: isSelected ? ColorManager.black : ColorManager.white,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHistoryEntry(BuildContext context, BarterHistoryM entry) {
    return Container(
      margin: EdgeInsets.only(bottom: AppHeight.s12),
      padding: EdgeInsets.all(AppWidth.s16),
      decoration: BoxDecoration(
        color: ColorManager.secondaryDark,
        borderRadius: BorderRadius.circular(AppRadius.s12),
      ),
      child: Row(
        children: [
          // Use Button or Done Icon
          if (!entry.used)
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: AppWidth.s12,
                vertical: AppHeight.s8,
              ),
              decoration: BoxDecoration(
                color: ColorManager.primaryLight,
                borderRadius: BorderRadius.circular(AppRadius.s8),
              ),
              child: GestureDetector(
                onTap: () {
                  context.read<BarterBloc>().add(BarterEvent.useResult(entry.id));
                },
                child: Text(
                  'استخدم',
                  style: getBoldStyle(
                    fontSize: FontSize.s12,
                    color: ColorManager.white,
                  ),
                ),
              ),
            )
          else
            Row(
              children: [
                Icon(
                  Icons.check_circle,
                  color: ColorManager.success,
                  size: AppSize.s20,
                ),
                SizedBox(width: AppWidth.s4),
                Text(
                  'تم',
                  style: getBoldStyle(
                    fontSize: FontSize.s12,
                    color: ColorManager.success,
                  ),
                ),
              ],
            ),
          
          SizedBox(width: AppWidth.s12),
          
          // Result Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _formatTimeAgo(entry.date),
                  style: getRegularStyle(
                    fontSize: FontSize.s12,
                    color: ColorManager.white.withValues(alpha: 0.6),
                  ),
                ),
              ],
            ),
          ),
          
          SizedBox(width: AppWidth.s12),
          
          // Result Icon
          Container(
            width: AppWidth.s48,
            height: AppHeight.s48,
            decoration: BoxDecoration(
              color: ColorManager.backgroundDark,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: BarterItemIcon(
                icon: entry.result.icon,
                rarity: entry.result.rarity,
                size: AppWidth.s32,
              ),
            ),
          ),
          
          SizedBox(width: AppWidth.s8),
          
          // Arrow
          Icon(
            Icons.arrow_back_ios_rounded,
            color: ColorManager.white.withValues(alpha: 0.5),
            size: AppSize.s16,
          ),
          
          SizedBox(width: AppWidth.s8),
          
          // Ingredients
          Row(
            children: [
              // Item 1
              Container(
                width: AppWidth.s32,
                height: AppHeight.s32,
                decoration: BoxDecoration(
                  color: ColorManager.backgroundDark,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: BarterItemIcon(
                    icon: entry.item1.icon,
                    rarity: entry.item1.rarity,
                    size: AppWidth.s24,
                  ),
                ),
              ),
              SizedBox(width: AppWidth.s4),
              Text(
                '+',
                style: TextStyle(
                  color: ColorManager.white.withValues(alpha: 0.5),
                  fontSize: FontSize.s16,
                ),
              ),
              SizedBox(width: AppWidth.s4),
              // Item 2
              Container(
                width: AppWidth.s32,
                height: AppHeight.s32,
                decoration: BoxDecoration(
                  color: ColorManager.backgroundDark,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: BarterItemIcon(
                    icon: entry.item2.icon,
                    rarity: entry.item2.rarity,
                    size: AppWidth.s24,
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
