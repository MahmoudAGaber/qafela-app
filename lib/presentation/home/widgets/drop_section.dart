import 'dart:async';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../domain/models/model.dart';
import '../../resources/routes.dart';
import '../../resources/color_manager.dart';
import '../../resources/values_manager.dart';
import '../../resources/style_manager.dart';
import '../../resources/font_manager.dart';

class DropSection extends StatefulWidget {
  final bool isActive;
  final DateTime targetTime;
  final List<DropItemM> currentItems;
  final int sessionNumber;
  final String? qafalaName;
  final String? qafalaImageUrl;

  const DropSection({
    super.key,
    required this.isActive,
    required this.targetTime,
    required this.currentItems,
    this.sessionNumber = 1,
    this.qafalaName,
    this.qafalaImageUrl,
  });

  @override
  State<DropSection> createState() => _DropSectionState();
}

class _DropSectionState extends State<DropSection> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _syncTimer();
  }

  @override
  void didUpdateWidget(covariant DropSection oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isActive != widget.isActive) {
      _syncTimer();
    }
  }

  void _syncTimer() {
    _timer?.cancel();
    if (widget.isActive) {
      _timer = Timer.periodic(const Duration(seconds: 1), (_) {
        if (mounted) {
          setState(() {});
        }
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.isActive) {
      final name = _resolveQafalaName();
      final startTimeLabel = _formatTime(widget.targetTime);
      return Container(
        padding: EdgeInsets.all(AppWidth.s20),
        decoration: BoxDecoration(
          color: ColorManager.primary,
          borderRadius: BorderRadius.circular(AppRadius.s20),
          boxShadow: [
            BoxShadow(
              color: ColorManager.primary.withValues(alpha: 0.1),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
          image: widget.qafalaImageUrl != null && widget.qafalaImageUrl!.isNotEmpty
              ? DecorationImage(
                  image: NetworkImage(widget.qafalaImageUrl!),
                  fit: BoxFit.cover,
                  colorFilter: ColorFilter.mode(
                    ColorManager.secondaryDark.withValues(alpha: 0.55),
                    BlendMode.darken,
                  ),
                )
              : null,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "القافلة القادمة",
              style: getBoldStyle(
                fontSize: FontSize.s20,
                color: ColorManager.white,
              ),
            ),
            SizedBox(height: AppHeight.s12),
            if (name.isNotEmpty)
              Text(
                name,
                style: getBoldStyle(
                  fontSize: FontSize.s16,
                  color: ColorManager.white,
                ),
              ),
            SizedBox(height: AppHeight.s6),
            Text(
              "متاحة الساعة $startTimeLabel",
              style: getRegularStyle(
                fontSize: FontSize.s13,
                color: ColorManager.white.withValues(alpha: 0.85),
              ),
            ),
            SizedBox(height: AppHeight.s12),
            CountdownTimer(
              title: "تبدأ خلال",
              targetTime: widget.targetTime,
              valueColor: ColorManager.white,
              labelColor: ColorManager.white.withValues(alpha: 0.85),
              boxColor: ColorManager.white.withValues(alpha: 0.12),
              borderColor: ColorManager.white.withValues(alpha: 0.2),
            ),
          ],
        ),
      );
    }

    final timeRemaining = widget.targetTime.difference(DateTime.now());
    final hours = timeRemaining.inHours;
    final minutes = timeRemaining.inMinutes.remainder(60);
    final seconds = timeRemaining.inSeconds.remainder(60);
    final timeString = "${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}";
    final name = _resolveQafalaName();

    return Container(
      height: AppHeight.s200,
      decoration: BoxDecoration(
        color: ColorManager.secondaryDark,
        borderRadius: BorderRadius.circular(AppRadius.s20),
        boxShadow: [
          BoxShadow(
            color: ColorManager.shadowDark,
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
        image: widget.qafalaImageUrl != null && widget.qafalaImageUrl!.isNotEmpty
            ? DecorationImage(
                image: NetworkImage(widget.qafalaImageUrl!),
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(
                  ColorManager.secondaryDark.withValues(alpha: 0.55),
                  BlendMode.darken,
                ),
              )
            : null,
        // Background gradient when no image is provided
        gradient: widget.qafalaImageUrl == null || widget.qafalaImageUrl!.isEmpty
            ? LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [
                  ColorManager.secondaryDark,
                  ColorManager.secondaryDark.withValues(alpha: 0.8),
                  ColorManager.warning.withValues(alpha: 0.3),
                  ColorManager.warning.withValues(alpha: 0.5),
                ],
                stops: const [0.0, 0.3, 0.7, 1.0],
              )
            : null,
      ),
      child: Stack(
        children: [
          // Background glow effect
          Positioned(
            right: -AppWidth.s50,
            top: -AppHeight.s50,
            child: Container(
              width: AppWidth.s200,
              height: AppHeight.s200,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    ColorManager.warning.withValues(alpha: 0.3),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          
          Padding(
            padding: EdgeInsets.all(AppWidth.s16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top Section
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Countdown Timer (Top Left)
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: AppWidth.s12,
                        vertical: AppHeight.s8,
                      ),
                      decoration: BoxDecoration(
                        color: ColorManager.secondaryDark.withValues(alpha: 0.8),
                        borderRadius: BorderRadius.circular(AppRadius.s12),
                      ),
                      child: Text(
                        timeString,
                        style: getBoldStyle(
                          fontSize: FontSize.s18,
                          color: ColorManager.white,
                        ),
                      ),
                    ),
                    // Session Number (Top Right)
                    Row(
                      children: [
                        Text(
                          "الجلسة الحالية #${widget.sessionNumber}",
                          style: getBoldStyle(
                            fontSize: FontSize.s14,
                            color: ColorManager.white,
                          ),
                        ),
                        SizedBox(width: AppWidth.s4),
                        Container(
                          width: AppWidth.s20,
                          height: AppHeight.s20,
                          decoration: BoxDecoration(
                            color: ColorManager.secondaryDark.withValues(alpha: 0.8),
                            borderRadius: BorderRadius.circular(AppRadius.s4),
                          ),
                          child: Icon(
                            Icons.access_time_rounded,
                            color: ColorManager.white,
                            size: AppSize.s14,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                
                SizedBox(height: AppHeight.s8),
                
                Text(
                  "ينتهي الإسقاط خلال",
                  style: getRegularStyle(
                    fontSize: FontSize.s12,
                    color: ColorManager.white.withValues(alpha: 0.8),
                  ),
                ),
                
                const Spacer(),
                
                // Bottom Section
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Item Info
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: AppWidth.s12,
                        vertical: AppHeight.s8,
                      ),
                      decoration: BoxDecoration(
                        color: ColorManager.secondaryDark.withValues(alpha: 0.8),
                        borderRadius: BorderRadius.circular(AppRadius.s12),
                      ),
                      child: Row(
                        children: [
                          Text(
                            "📦",
                            style: TextStyle(fontSize: 20),
                          ),
                          SizedBox(width: AppWidth.s8),
                          Text(
                            name.isNotEmpty ? name : "القافلة الحالية",
                            style: getBoldStyle(
                              fontSize: FontSize.s14,
                              color: ColorManager.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                    
                    // Join Button (Light Yellow/Gold)
                    ElevatedButton(
                      onPressed: () => context.push(Routes.drop),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: ColorManager.primaryLight,
                        foregroundColor: ColorManager.secondaryDark,
                        padding: EdgeInsets.symmetric(
                          horizontal: AppWidth.s16,
                          vertical: AppHeight.s10,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppRadius.s12),
                        ),
                        elevation: 4,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            "انضم الآن",
                            style: getBoldStyle(
                              fontSize: FontSize.s14,
                              color: ColorManager.secondaryDark,
                            ),
                          ),
                          SizedBox(width: AppWidth.s4),
                          Icon(
                            Icons.arrow_back_ios_rounded,
                            size: AppSize.s14,
                            color: ColorManager.secondaryDark,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _resolveQafalaName() {
    if (widget.qafalaName != null && widget.qafalaName!.trim().isNotEmpty) {
      return widget.qafalaName!.trim();
    }
    if (widget.currentItems.isNotEmpty) {
      return widget.currentItems.first.name;
    }
    return '';
  }

  String _formatTime(DateTime time) {
    final hours = time.hour.toString().padLeft(2, '0');
    final minutes = time.minute.toString().padLeft(2, '0');
    return '$hours:$minutes';
  }

  Widget _buildItemCard(DropItemM item) {
    double progress = 0.0;
    if (item.maxStock > 0) {
      progress = (item.maxStock - item.stock) / item.maxStock;
      if (progress.isNaN) progress = 0.0;
      progress = progress.clamp(0.0, 1.0);
    }
    final rarity = item.rarity;
    final rarityLabel = rarity.localizationKey.tr();
    final isBarter = rarity == ItemRarity.barter || rarity == ItemRarity.barterResult;

    return Container(
      padding: EdgeInsets.all(AppWidth.s12),
      decoration: BoxDecoration(
        color: ColorManager.backgroundLight,
        borderRadius: BorderRadius.circular(AppRadius.s12),
        border: Border.all(
          color: ColorManager.borderColor,
          width: 1,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            item.icon,
            style: const TextStyle(fontSize: 32),
          ),
          SizedBox(height: AppHeight.s8),
          Text(
            item.name,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: getBoldStyle(
              fontSize: FontSize.s13,
              color: ColorManager.textPrimary,
            ),
          ),
          SizedBox(height: AppHeight.s8),
          if (item.type == "points") ...[
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: AppWidth.s8,
                vertical: AppHeight.s4,
              ),
              decoration: BoxDecoration(
                color: ColorManager.success.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(AppRadius.s8),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.star_rounded,
                    size: AppSize.s14,
                    color: ColorManager.success,
                  ),
                  SizedBox(width: AppWidth.s4),
                  Text(
                    "+${item.pointsValue ?? item.price}",
                    style: getBoldStyle(
                      fontSize: FontSize.s12,
                      color: ColorManager.success,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: AppHeight.s8),
            LinearProgressIndicator(
              value: progress,
              backgroundColor: ColorManager.lightGrey,
              valueColor: AlwaysStoppedAnimation<Color>(ColorManager.primary),
              minHeight: 6,
              borderRadius: BorderRadius.circular(AppRadius.s3),
            ),
            SizedBox(height: AppHeight.s6),
            Text(
              "متاح x${item.stock}",
              style: getRegularStyle(
                fontSize: FontSize.s11,
                color: ColorManager.textSecondary,
              ),
            ),
          ] else ...[
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: AppWidth.s8,
                vertical: AppHeight.s4,
              ),
              decoration: BoxDecoration(
                color: ColorManager.warning.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(AppRadius.s8),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.lock_rounded,
                    size: AppSize.s14,
                    color: ColorManager.warning,
                  ),
                  SizedBox(width: AppWidth.s4),
                  Text(
                    rarityLabel,
                    style: getBoldStyle(
                      fontSize: FontSize.s12,
                      color: ColorManager.warning,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: AppHeight.s6),
            Text(
              isBarter ? "للمقايضة" : "مرة واحدة",
              style: getRegularStyle(
                fontSize: FontSize.s11,
                color: ColorManager.textSecondary,
              ),
            ),
            SizedBox(height: AppHeight.s4),
            Text(
              "${item.stock}/${item.maxStock}",
              style: getRegularStyle(
                fontSize: FontSize.s11,
                color: ColorManager.textSecondary,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class CountdownTimer extends StatefulWidget {
  final String title;
  final DateTime targetTime;
  final Color? valueColor;
  final Color? labelColor;
  final Color? boxColor;
  final Color? borderColor;

  const CountdownTimer({
    super.key,
    required this.title,
    required this.targetTime,
    this.valueColor,
    this.labelColor,
    this.boxColor,
    this.borderColor,
  });

  @override
  State<CountdownTimer> createState() => _CountdownTimerState();
}

class _CountdownTimerState extends State<CountdownTimer> {
  Duration _timeLeft = Duration.zero;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _updateTime();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _updateTime());
  }

  void _updateTime() {
    final now = DateTime.now();
    final diff = widget.targetTime.difference(now);
    setState(() {
      _timeLeft = diff.isNegative ? Duration.zero : diff;
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    String two(int n) => n.toString().padLeft(2, '0');
    final hours = two(_timeLeft.inHours);
    final minutes = two(_timeLeft.inMinutes.remainder(60));
    final seconds = two(_timeLeft.inSeconds.remainder(60));

    return Column(
      children: [
        Text(
          widget.title,
          style: getMediumStyle(
            fontSize: FontSize.s14,
            color: widget.labelColor ?? ColorManager.textSecondary,
          ),
        ),
        SizedBox(height: AppHeight.s10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _timeBox(hours, "ساعة"),
            SizedBox(width: AppWidth.s8),
            _timeBox(minutes, "دقيقة"),
            SizedBox(width: AppWidth.s8),
            _timeBox(seconds, "ثانية"),
          ],
        ),
      ],
    );
  }

  Widget _timeBox(String value, String label) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppWidth.s12,
        vertical: AppHeight.s8,
      ),
      decoration: BoxDecoration(
        color: widget.boxColor ?? ColorManager.primary.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(AppRadius.s10),
        border: Border.all(
          color: widget.borderColor ?? ColorManager.primary.withValues(alpha: 0.2),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: getBoldStyle(
              fontSize: FontSize.s18,
              color: widget.valueColor ?? ColorManager.primary,
            ),
          ),
          SizedBox(height: AppHeight.s2),
          Text(
            label,
            style: getRegularStyle(
              fontSize: FontSize.s11,
              color: widget.labelColor ?? ColorManager.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
