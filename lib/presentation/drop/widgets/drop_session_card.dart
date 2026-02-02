import 'dart:async';
import 'package:flutter/material.dart';
import '../../../domain/models/model.dart';
import '../../resources/color_manager.dart';
import '../../resources/values_manager.dart';
import '../../resources/style_manager.dart';
import '../../resources/font_manager.dart';

class DropSessionCard extends StatefulWidget {
  final DropSessionM dropSession;

  const DropSessionCard({
    super.key,
    required this.dropSession,
  });

  @override
  State<DropSessionCard> createState() => _DropSessionCardState();
}

class _DropSessionCardState extends State<DropSessionCard> {
  Timer? _countdownTimer;
  Duration _timeRemaining = Duration.zero;

  @override
  void initState() {
    super.initState();
    _updateTimeRemaining();
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) {
        setState(() {
          _updateTimeRemaining();
        });
      }
    });
  }

  void _updateTimeRemaining() {
    final now = DateTime.now();
    final endTime = widget.dropSession.endTime;
    final difference = endTime.difference(now);
    _timeRemaining = difference.isNegative ? Duration.zero : difference;
  }

  @override
  void dispose() {
    _countdownTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isActive = widget.dropSession.isActive;
    final currentStock = widget.dropSession.currentStock;
    // Calculate maxStock from availableItems or use default
    final maxStock = widget.dropSession.availableItems.fold<int>(
      0,
      (sum, item) => sum + item.maxStock,
    );
    final calculatedMaxStock = maxStock > 0 ? maxStock : 50; // Default to 50 if no items
    final progress = calculatedMaxStock > 0 ? (calculatedMaxStock - currentStock) / calculatedMaxStock : 0.0;
    
    final hours = _timeRemaining.inHours;
    final minutes = _timeRemaining.inMinutes.remainder(60);
    final timeString = "${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}";

    return Container(
      height: AppHeight.s350, // Increased height for better circular progress display
      padding: EdgeInsets.all(AppWidth.s20),
      decoration: BoxDecoration(
        color: ColorManager.secondaryDark, // Dark gray card
        borderRadius: BorderRadius.circular(AppRadius.s20),
        boxShadow: [
          BoxShadow(
            color: ColorManager.shadowDark,
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // Top Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Left - Remaining Stock
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'المتبقي',
                    style: getRegularStyle(
                      fontSize: FontSize.s14,
                      color: ColorManager.white.withValues(alpha: 0.8),
                    ),
                  ),
                  SizedBox(height: AppHeight.s4),
                  Text(
                    '$currentStock / $calculatedMaxStock',
                    style: getBoldStyle(
                      fontSize: FontSize.s24,
                      color: ColorManager.white,
                    ),
                  ),
                ],
              ),
              
              // Right - Active Status
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppWidth.s12,
                  vertical: AppHeight.s8,
                ),
                decoration: BoxDecoration(
                  color: ColorManager.success,
                  borderRadius: BorderRadius.circular(AppRadius.s20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: AppSize.s8,
                      height: AppHeight.s8,
                      decoration: BoxDecoration(
                        color: ColorManager.white,
                        shape: BoxShape.circle,
                      ),
                    ),
                    SizedBox(width: AppWidth.s6),
                    Text(
                      'نشط الآن',
                      style: getBoldStyle(
                        fontSize: FontSize.s12,
                        color: ColorManager.white,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          
          SizedBox(height: AppHeight.s24),
          
          // Circular Progress Indicator with Countdown
          Expanded(
            child: Center(
              child: SizedBox(
                width: AppWidth.s200,
                height: AppHeight.s200,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Outer Ring (Background - Dark Gray)
                    SizedBox(
                      width: AppWidth.s200,
                      height: AppHeight.s200,
                      child: CircularProgressIndicator(
                        value: 1.0,
                        strokeWidth: 16,
                        backgroundColor: ColorManager.darkGrey.withValues(alpha: 0.3),
                        valueColor: AlwaysStoppedAnimation<Color>(ColorManager.darkGrey.withValues(alpha: 0.3)),
                      ),
                    ),
                    // Progress Ring (Yellow/Gold/Beige)
                    SizedBox(
                      width: AppWidth.s200,
                      height: AppHeight.s200,
                      child: CircularProgressIndicator(
                        value: progress.clamp(0.0, 1.0),
                        strokeWidth: 16,
                        backgroundColor: Colors.transparent,
                        valueColor: AlwaysStoppedAnimation<Color>(ColorManager.primaryLight), // Yellow/Gold/Beige
                      ),
                    ),
                    // Center Content
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          timeString,
                          style: getBoldStyle(
                            fontSize: FontSize.s40,
                            color: ColorManager.white,
                          ),
                        ),
                        SizedBox(height: AppHeight.s8),
                        Text(
                          'ينتهي العرض في',
                          style: getRegularStyle(
                            fontSize: FontSize.s14,
                            color: ColorManager.white.withValues(alpha: 0.8),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

