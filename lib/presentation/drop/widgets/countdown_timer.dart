import 'dart:async';
import 'package:flutter/material.dart';
import '../../resources/color_manager.dart';
import '../../resources/values_manager.dart';
import '../../resources/style_manager.dart';
import '../../resources/font_manager.dart';

class CountdownTimer extends StatefulWidget {
  final String title;
  final DateTime targetTime;
  final EdgeInsetsGeometry? padding;

  const CountdownTimer({
    super.key,
    required this.title,
    required this.targetTime,
    this.padding,
  });

  @override
  State<CountdownTimer> createState() => _CountdownTimerState();
}

class _CountdownTimerState extends State<CountdownTimer> {
  late Duration _timeLeft;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _calculateTimeLeft();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _calculateTimeLeft());
  }

  void _calculateTimeLeft() {
    final now = DateTime.now();
    final difference = widget.targetTime.difference(now);

    if (difference.isNegative) {
      _timer?.cancel();
      setState(() => _timeLeft = Duration.zero);
    } else {
      setState(() => _timeLeft = difference);
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _twoDigits(int n) => n.toString().padLeft(2, "0");

  @override
  Widget build(BuildContext context) {
    final hours = _twoDigits(_timeLeft.inHours.remainder(24));
    final minutes = _twoDigits(_timeLeft.inMinutes.remainder(60));
    final seconds = _twoDigits(_timeLeft.inSeconds.remainder(60));

    return Container(
      padding: widget.padding ?? EdgeInsets.all(AppWidth.s16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: ColorManager.goldGradient,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(AppRadius.s20),
        boxShadow: [
          BoxShadow(
            color: ColorManager.primary.withValues(alpha: 0.25),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.access_time_rounded,
                size: AppSize.s16,
                color: ColorManager.white,
              ),
              SizedBox(width: AppWidth.s6),
              Text(
                widget.title,
                style: getRegularStyle(
                  fontSize: FontSize.s14,
                  color: ColorManager.white.withValues(alpha: 0.9),
                ),
              ),
            ],
          ),
          SizedBox(height: AppHeight.s12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _TimeBox(value: hours, label: "ساعة"),
              SizedBox(width: AppWidth.s8),
              _TimeBox(value: minutes, label: "دقيقة"),
              SizedBox(width: AppWidth.s8),
              _TimeBox(value: seconds, label: "ثانية"),
            ],
          ),
        ],
      ),
    );
  }
}

class _TimeBox extends StatelessWidget {
  final String value;
  final String label;

  const _TimeBox({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppWidth.s60,
      padding: EdgeInsets.symmetric(
        vertical: AppHeight.s10,
        horizontal: AppWidth.s8,
      ),
      decoration: BoxDecoration(
        color: ColorManager.white.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(AppRadius.s12),
        border: Border.all(
          color: ColorManager.white.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: getBoldStyle(
              fontSize: FontSize.s20,
              color: ColorManager.white,
            ),
          ),
          SizedBox(height: AppHeight.s2),
          Text(
            label,
            style: getRegularStyle(
              fontSize: FontSize.s11,
              color: ColorManager.white.withValues(alpha: 0.8),
            ),
          ),
        ],
      ),
    );
  }
}
