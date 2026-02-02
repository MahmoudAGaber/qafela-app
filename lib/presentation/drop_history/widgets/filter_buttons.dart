import 'package:flutter/material.dart';
import '../../resources/color_manager.dart';
import '../../resources/values_manager.dart';
import '../../resources/style_manager.dart';
import '../../resources/font_manager.dart';

class FilterButtons extends StatelessWidget {
  final String selectedFilter;
  final Function(String) onFilterChanged;

  const FilterButtons({
    super.key,
    required this.selectedFilter,
    required this.onFilterChanged,
  });

  final List<Map<String, String>> filters = const [
    {'key': 'all', 'label': 'الكل'},
    {'key': 'active', 'label': 'نشطة'},
    {'key': 'finished', 'label': 'منتهية'},
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Row(
      children: filters.map((filter) {
        final isSelected = selectedFilter == filter['key'];
        
        return Expanded(
          child: GestureDetector(
            onTap: () => onFilterChanged(filter['key']!),
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: AppWidth.s4),
              padding: EdgeInsets.symmetric(vertical: AppHeight.s10),
              decoration: BoxDecoration(
                color: isSelected
                    ? ColorManager.primary
                    : ColorManager.secondaryDark,
                borderRadius: BorderRadius.circular(8),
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
          ),
        );
      }).toList(),
    );
  }
}






