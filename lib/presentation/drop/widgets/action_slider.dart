import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../resources/routes.dart';
import '../../resources/color_manager.dart';
import '../../resources/values_manager.dart';
import '../../resources/style_manager.dart';
import '../../resources/font_manager.dart';

class ActionSlider extends StatelessWidget {
  final List<_NavCardData> items = [
    _NavCardData(icon: "🐪", label: "دخول القافلة", route: Routes.drop),
    _NavCardData(icon: "🏆", label: "الترتيب", route: Routes.leaderboard),
    _NavCardData(icon: "⛺", label: "الخيمة", route: Routes.profile),
    _NavCardData(icon: "💼", label: "المحفظة", route: Routes.wallet),
    _NavCardData(icon: "🏺", label: "مركز المقايضات", route: Routes.barter),
    _NavCardData(icon: "🎁", label: "مركز الجوائز", route: Routes.rewardCenter),
    _NavCardData(icon: "📜", label: "سجل القوافل", route: Routes.dropHistory),
    _NavCardData(icon: "⚙️", label: "الإعدادات", route: Routes.settings),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: AppHeight.s110,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: items.length,
        separatorBuilder: (_, __) => SizedBox(width: AppWidth.s12),
        itemBuilder: (context, index) {
          final item = items[index];
          return _NavCard(
            icon: item.icon,
            label: item.label,
            route: item.route,
          );
        },
      ),
    );
  }
}

class _NavCardData {
  final String icon;
  final String label;
  final String route;
  const _NavCardData({required this.icon, required this.label, required this.route});
}

class _NavCard extends StatelessWidget {
  final String icon;
  final String label;
  final String route;

  const _NavCard({required this.icon, required this.label, required this.route});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => context.push(route),
        borderRadius: BorderRadius.circular(AppRadius.s16),
        child: Container(
          width: AppWidth.s100,
          padding: EdgeInsets.all(AppWidth.s12),
          decoration: BoxDecoration(
            color: ColorManager.white,
            borderRadius: BorderRadius.circular(AppRadius.s16),
            boxShadow: [
              BoxShadow(
                color: ColorManager.shadowColor,
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
            border: Border.all(
              color: ColorManager.borderLight,
              width: 1,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.all(AppWidth.s8),
                decoration: BoxDecoration(
                  color: ColorManager.primary.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Text(
                  icon,
                  style: const TextStyle(fontSize: 28),
                ),
              ),
              SizedBox(height: AppHeight.s8),
              Text(
                label,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: getMediumStyle(
                  fontSize: FontSize.s12,
                  color: ColorManager.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
