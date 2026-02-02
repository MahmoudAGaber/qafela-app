import 'package:flutter/material.dart';
import '../../resources/color_manager.dart';
import '../../resources/values_manager.dart';
import '../../resources/style_manager.dart';
import '../../resources/font_manager.dart';

class FilterChips extends StatelessWidget {
  final String selectedFilter;
  final Function(String) onFilterChanged;

  const FilterChips({
    super.key,
    required this.selectedFilter,
    required this.onFilterChanged,
  });

  final List<Map<String, String>> filters = const [
    {'key': 'all', 'label': 'الكل'},
    {'key': 'points', 'label': 'النقاط'},
    {'key': 'caravan', 'label': 'القوافل'},
    {'key': 'store', 'label': 'المتجر'},
    {'key': 'barter', 'label': 'المقايضة'},
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Container(
      height: 40,
      padding: EdgeInsets.symmetric(horizontal: AppWidth.s16),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: filters.length,
        separatorBuilder: (context, index) => SizedBox(width: AppWidth.s8),
        itemBuilder: (context, index) {
          final filter = filters[index];
          final isSelected = selectedFilter == filter['key'];
          
          return GestureDetector(
            onTap: () => onFilterChanged(filter['key']!),
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: AppWidth.s16,
                vertical: AppHeight.s8,
              ),
              decoration: BoxDecoration(
                color: isSelected
                    ? ColorManager.primary
                    : ColorManager.secondaryDark,
                borderRadius: BorderRadius.circular(9999),
              ),
              child: Center(
                child: Text(
                  filter['label']!,
                  style: getBoldStyle(
                    fontSize: FontSize.s14,
                    color: isSelected
                        ? ColorManager.secondaryDark
                        : theme.colorScheme.onSurface,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}





