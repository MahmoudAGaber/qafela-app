import 'package:flutter/material.dart';
import '../../resources/values_manager.dart';
import '../../resources/assets_manager.dart';
import '../views/main_navigation_view.dart';

class CustomBottomNavBar extends StatelessWidget {
  final MainTab currentTab;
  final Function(MainTab) onTabChanged;

  const CustomBottomNavBar({
    super.key,
    required this.currentTab,
    required this.onTabChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Container(
      decoration: BoxDecoration(
        color: theme.cardTheme.color ?? theme.colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Container(
        height: AppHeight.s75,
        padding: EdgeInsets.symmetric(
          horizontal: AppWidth.s8,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavItem(
              context: context,
              tab: MainTab.home,
              icon: ImageAssets.qafala,
              theme: theme,
            ),
            _buildNavItem(
              context: context,
              tab: MainTab.drop,
              icon: ImageAssets.qafala,
              theme: theme,
            ),
            _buildNavItem(
              context: context,
              tab: MainTab.leaderboard,
              icon: ImageAssets.topRanking,
              theme: theme,
            ),
            _buildNavItem(
              context: context,
              tab: MainTab.profile,
              icon: ImageAssets.tint,
              theme: theme,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required BuildContext context,
    required MainTab tab,
    required String icon,
    required ThemeData theme,
  }) {
    final isActive = currentTab == tab;

    return Expanded(
      child: InkWell(
        onTap: () => onTabChanged(tab),
        borderRadius: BorderRadius.circular(AppRadius.s12),
        child: Container(
          padding: EdgeInsets.symmetric(vertical: AppHeight.s12),
          child: Center(
            child: Image.asset(
              icon,
              height: isActive ? AppHeight.s36 : AppHeight.s32,
              width: isActive ? AppWidth.s36 : AppWidth.s32,
              fit: BoxFit.contain,
              opacity: AlwaysStoppedAnimation(isActive ? 1.0 : 0.6),
            ),
          ),
        ),
      ),
    );
  }
}

