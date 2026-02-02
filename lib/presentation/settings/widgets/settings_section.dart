import 'package:flutter/material.dart';
import '../../resources/color_manager.dart';
import '../../resources/values_manager.dart';
import '../../resources/style_manager.dart';
import '../../resources/font_manager.dart';

class SettingsSection extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const SettingsSection({
    super.key,
    required this.title,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(
            right: AppWidth.s16,
            bottom: AppHeight.s12,
          ),
          child: Text(
            title,
            style: getBoldStyle(
              fontSize: FontSize.s18,
              color: ColorManager.white,
            ),
          ),
        ),
        ...children,
        SizedBox(height: AppHeight.s24),
      ],
    );
  }
}







