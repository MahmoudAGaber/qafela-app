import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../resources/color_manager.dart';
import '../../resources/values_manager.dart';
import '../../resources/style_manager.dart';
import '../../resources/font_manager.dart';

class NavCard extends StatelessWidget {
  final String icon;
  final String label;
  final String route;

  const NavCard({
    super.key,
    required this.icon,
    required this.label,
    required this.route,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.push(route),
      child: Container(
        width: AppWidth.s80,
        margin: EdgeInsets.only(right: AppWidth.s12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: AppWidth.s64,
              height: AppHeight.s64,
              decoration: BoxDecoration(
                color: ColorManager.secondaryDark,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: ColorManager.shadowDark,
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Center(
                child: Image.asset(
                  icon,
                  height: AppHeight.s45,
                  width: AppWidth.s45,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            SizedBox(height: AppHeight.s8),
            Text(
              label,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: getRegularStyle(
                fontSize: FontSize.s12,
                color: ColorManager.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
