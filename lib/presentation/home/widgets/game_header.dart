import 'package:flutter/material.dart';
import 'package:qafela/presentation/resources/assets_manager.dart';
import '../../resources/color_manager.dart';
import '../../resources/values_manager.dart';
import '../../resources/style_manager.dart';
import '../../resources/font_manager.dart';

class GameHeader extends StatelessWidget {
  final String logoPath;

  const GameHeader({super.key, required this.logoPath});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppWidth.s20,
        vertical: AppHeight.s16,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [


          // Right side - Notification Bell with red dot
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: AppWidth.s40,
                height: AppHeight.s40,
                // decoration: BoxDecoration(
                //   color: ColorManager.secondaryDark,
                //   shape: BoxShape.circle,
                // ),
                child: InkWell(
                  onTap: () {
                  },
                  child: Image.asset(
                    ImageAssets.bell,
                    height: AppHeight.s45,
                    width: AppWidth.s45,
                    fit: BoxFit.fill,
                  ),
                ),
              ),
              Positioned(
                right: AppWidth.s8,
                top: AppHeight.s8,
                child: Container(
                  width: AppSize.s8,
                  height: AppHeight.s8,
                  decoration: BoxDecoration(
                    color: ColorManager.error,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: ColorManager.secondaryDark,
                      width: 1.5,
                    ),
                  ),
                ),
              ),
            ],
          ),

          // Left side - Logo
          Container(
            width: AppWidth.s50,
            height: AppHeight.s50,
            // decoration: BoxDecoration(
            //   gradient: LinearGradient(
            //     colors: ColorManager.goldGradient,
            //   ),
            //   shape: BoxShape.circle,
            // ),
            child: ClipOval(
              child: Image.asset(
                "assets/images/logo.png",
                height: AppHeight.s50,
                width: AppWidth.s50,
                fit: BoxFit.fill,
                errorBuilder: (context, error, stackTrace) {
                  return Icon(
                    Icons.image_not_supported,
                    color: ColorManager.white,
                    size: AppSize.s20,
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
