import 'package:flutter/material.dart';
import '../../resources/color_manager.dart';
import '../../resources/values_manager.dart';
import '../../resources/style_manager.dart';
import '../../resources/font_manager.dart';

class SummaryStatsCard extends StatelessWidget {
  final String label;
  final int value;
  final IconData icon;
  final Color iconColor;

  const SummaryStatsCard({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Expanded(
      child: Container(
        padding: EdgeInsets.all(AppWidth.s16),
        decoration: BoxDecoration(
          color: ColorManager.secondaryDark,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: iconColor,
              size: 32,
            ),
            SizedBox(height: AppHeight.s8),
            Text(
              label,
              style: getRegularStyle(
                fontSize: FontSize.s12,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: AppHeight.s4),
            Text(
              value.toString(),
              style: getBoldStyle(
                fontSize: FontSize.s20,
                color: theme.colorScheme.onSurface,
              ),
            ),
          ],
        ),
      ),
    );
  }
}






