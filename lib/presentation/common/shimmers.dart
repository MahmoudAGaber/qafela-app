import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../resources/color_manager.dart';
import '../resources/values_manager.dart';

class CustomShimmerWrapW extends StatelessWidget {
  const CustomShimmerWrapW({
    super.key,
    this.spacing,
    this.runSpacing,
    required this.width,
    required this.height,
    this.borderRadius,
    required this.itemCount,
    this.direction,
    this.padding,
  });
  final double? spacing;
  final double? runSpacing;
  final double width;
  final double height;
  final int itemCount;
  final EdgeInsetsGeometry? padding;
  final Axis? direction;
  final BorderRadiusGeometry? borderRadius;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding ?? EdgeInsets.zero,
      child: Wrap(
        direction: direction ?? Axis.horizontal,
        spacing: spacing ?? AppWidth.s16,
        runSpacing: runSpacing ?? AppHeight.s16,
        children: List.generate(
          itemCount,
          (index) => CustomShimmerCardW(
              width: width, height: height, borderRadius: borderRadius),
        ),
      ),
    );
  }
}

class CustomShimmerCardW extends StatelessWidget {
  const CustomShimmerCardW({
    super.key,
    required this.width,
    required this.height,
    this.borderRadius,
    this.padding,
    this.circler = false,
  });

  final double width;
  final double height;
  final BorderRadiusGeometry? borderRadius;
  final EdgeInsetsGeometry? padding;
  final bool circler;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding ?? EdgeInsets.only(left: AppWidth.s6),
      child: Shimmer(
          gradient: const LinearGradient(
            colors: [
              Color(0xFFEBEBF4),
              Color(0xFFF4F4F4),
              Color(0xFFEBEBF4),
            ],
            stops: [
              0.1,
              0.3,
              0.4,
            ],
            begin: Alignment(-1.0, -0.3),
            end: Alignment(1.0, 0.3),
            tileMode: TileMode.clamp,
          ),
          child: Container(
            width: width,
            height: height,
            decoration: BoxDecoration(
              shape: circler ? BoxShape.circle : BoxShape.rectangle,
              borderRadius: circler
                  ? null
                  : borderRadius ?? BorderRadius.circular(AppRadius.s8),
              color: ColorManager.black,
            ),
          )),
    );
  }
}

class UserProfileShimmer extends StatelessWidget {
  const UserProfileShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer(
      gradient: const LinearGradient(
        colors: [
          Color(0xFFEBEBF4),
          Color(0xFFF4F4F4),
          Color(0xFFEBEBF4),
        ],
        stops: [
          0.1,
          0.3,
          0.4,
        ],
        begin: Alignment(-1.0, -0.3),
        end: Alignment(1.0, 0.3),
        tileMode: TileMode.clamp,
      ),
      child: SingleChildScrollView(
        child: Column(
          children: [
            // Profile Top Section (Avatar)
            Container(
              width: double.infinity,
              height: AppHeight.s200,
              decoration: BoxDecoration(
                color: ColorManager.black,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(AppRadius.s20),
                  bottomRight: Radius.circular(AppRadius.s20),
                ),
              ),
              child: Stack(
                children: [
                  // Background
                  Container(
                    width: double.infinity,
                    height: double.infinity,
                    decoration: BoxDecoration(
                      color: ColorManager.black,
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(AppRadius.s20),
                        bottomRight: Radius.circular(AppRadius.s20),
                      ),
                    ),
                  ),
                  // Avatar
                  Positioned(
                    bottom: AppHeight.s20,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: Container(
                        width: AppWidth.s100,
                        height: AppWidth.s100,
                        decoration: const BoxDecoration(
                          color: ColorManager.black,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            SizedBox(height: AppHeight.s60), // Space for avatar overlap
            
            // Name
            Container(
              width: AppWidth.s150,
              height: AppHeight.s24,
              decoration: BoxDecoration(
                color: ColorManager.black,
                borderRadius: BorderRadius.circular(AppRadius.s12),
              ),
            ),
            
            SizedBox(height: AppHeight.s8),
            
            // User ID
            Container(
              width: AppWidth.s100,
              height: AppHeight.s16,
              decoration: BoxDecoration(
                color: ColorManager.black,
                borderRadius: BorderRadius.circular(AppRadius.s8),
              ),
            ),
            
            SizedBox(height: AppHeight.s15),
            
            // Action Buttons (Start Chat & Follow)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: AppWidth.s16),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      height: AppHeight.s40,
                      decoration: BoxDecoration(
                        color: ColorManager.black,
                        borderRadius: BorderRadius.circular(AppRadius.s8),
                      ),
                    ),
                  ),
                  SizedBox(width: AppWidth.s5),
                  Expanded(
                    child: Container(
                      height: AppHeight.s40,
                      decoration: BoxDecoration(
                        color: ColorManager.black,
                        borderRadius: BorderRadius.circular(AppRadius.s8),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            SizedBox(height: AppHeight.s5),
            
            // Social Media Buttons
            Padding(
              padding: EdgeInsets.symmetric(horizontal: AppWidth.s16),
              child: Row(
                children: List.generate(
                  5,
                  (index) => Expanded(
                    child: Container(
                      height: AppHeight.s40,
                      margin: EdgeInsets.only(right: index < 4 ? AppWidth.s5 : 0),
                      decoration: BoxDecoration(
                        color: ColorManager.black,
                        borderRadius: BorderRadius.circular(AppRadius.s5),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            
            SizedBox(height: AppHeight.s5),
            
            // Stats Row
            Padding(
              padding: EdgeInsets.symmetric(horizontal: AppWidth.s16),
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppWidth.s20,
                  vertical: AppHeight.s6,
                ),
                decoration: BoxDecoration(
                  color: ColorManager.black,
                  borderRadius: BorderRadius.circular(AppRadius.s5),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: List.generate(
                    4,
                    (index) => Column(
                      children: [
                        Container(
                          width: AppWidth.s30,
                          height: AppHeight.s16,
                          decoration: BoxDecoration(
                            color: ColorManager.black,
                            borderRadius: BorderRadius.circular(AppRadius.s8),
                          ),
                        ),
                        SizedBox(height: AppHeight.s4),
                        Container(
                          width: AppWidth.s20,
                          height: AppHeight.s12,
                          decoration: BoxDecoration(
                            color: ColorManager.black,
                            borderRadius: BorderRadius.circular(AppRadius.s6),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            
            SizedBox(height: AppHeight.s10),
            
            // Tabs
            Padding(
              padding: EdgeInsets.symmetric(horizontal: AppWidth.s16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(
                  3,
                  (index) => Container(
                    width: AppWidth.s80,
                    height: AppHeight.s40,
                    decoration: BoxDecoration(
                      color: ColorManager.black,
                      borderRadius: BorderRadius.circular(AppRadius.s5),
                    ),
                  ),
                ),
              ),
            ),
            
            SizedBox(height: AppHeight.s30),
            
            // Content Area (Products/Jobs/Services)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: AppWidth.s16),
              child: Column(
                children: List.generate(
                  4,
                  (index) => Container(
                    width: double.infinity,
                    height: AppHeight.s120,
                    margin: EdgeInsets.only(bottom: AppHeight.s8),
                    decoration: BoxDecoration(
                      color: ColorManager.black,
                      borderRadius: BorderRadius.circular(AppRadius.s8),
                    ),
                  ),
                ),
              ),
            ),
            
            SizedBox(height: AppHeight.s20),
          ],
        ),
      ),
    );
  }
}


