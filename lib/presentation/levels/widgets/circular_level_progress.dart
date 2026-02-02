import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../../resources/color_manager.dart';
import '../../resources/values_manager.dart';
import '../../resources/style_manager.dart';
import '../../resources/font_manager.dart';
import '../../../domain/models/model.dart';

class CircularLevelProgress extends StatelessWidget {
  final LevelM currentLevel;
  final int currentPoints;
  final LevelM? nextLevel;

  const CircularLevelProgress({
    super.key,
    required this.currentLevel,
    required this.currentPoints,
    this.nextLevel,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    // Calculate progress within current level using XP
    final currentLevelXP = currentLevel.xpRequired;
    final nextLevelXP = nextLevel?.xpRequired ?? currentLevelXP;
    final totalXP = currentPoints; // This should be total XP
    
    final levelProgress = nextLevel != null
        ? ((totalXP - currentLevelXP) / (nextLevelXP - currentLevelXP))
            .clamp(0.0, 1.0)
        : 1.0;
    
    final remainingXP = nextLevel != null
        ? (nextLevelXP - totalXP).clamp(0, nextLevelXP - currentLevelXP)
        : 0;

    return Column(
      children: [
        // Circular Progress Indicator - Smaller size
        SizedBox(
          width: 140,
          height: 140,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Background circle
              Container(
                width: 140,
                height: 140,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.transparent,
                ),
                child: CustomPaint(
                  painter: CircularProgressPainter(
                    progress: levelProgress,
                    backgroundColor: theme.colorScheme.surface.withValues(alpha: 0.2),
                    progressColor: ColorManager.primary,
                    strokeWidth: 8,
                  ),
                ),
              ),
              
              // Star icon at top
              Positioned(
                top: 0,
                child: Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: ColorManager.primary,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.star_rounded,
                    color: Colors.white,
                    size: 14,
                  ),
                ),
              ),
              
              // Center content
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '${currentLevel.level}',
                    style: getBoldStyle(
                      fontSize: FontSize.s40,
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                  SizedBox(height: AppHeight.s2),
                  Text(
                    'المستوى',
                    style: getRegularStyle(
                      fontSize: FontSize.s12,
                      color: ColorManager.primary,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        
        SizedBox(height: AppHeight.s20),
        
        // Level Title
        Text(
          currentLevel.title,
          style: getBoldStyle(
            fontSize: FontSize.s20,
            color: theme.colorScheme.onSurface,
          ),
        ),
        
        SizedBox(height: AppHeight.s12),
        
        // Progress Text
        if (nextLevel != null && remainingXP > 0)
          Text(
            'باقي ${remainingXP.toString().replaceAllMapped(
              RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
              (Match m) => '${m[1]},',
            )} XP للوصول إلى مستوى ${nextLevel!.title}',
            style: getRegularStyle(
              fontSize: FontSize.s14,
              color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
            ),
            textAlign: TextAlign.center,
          ),
        
        SizedBox(height: AppHeight.s16),
        
        // XP Bar
        Container(
          width: 200,
          height: 6,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(9999),
          ),
          child: FractionallySizedBox(
            alignment: Alignment.centerRight,
            widthFactor: levelProgress,
            child: Container(
              decoration: BoxDecoration(
                color: ColorManager.primary,
                borderRadius: BorderRadius.circular(9999),
              ),
            ),
          ),
        ),
        
        SizedBox(height: AppHeight.s8),
        
        // XP Text
        Text(
          '${(totalXP - currentLevelXP).toString().replaceAllMapped(
            RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
            (Match m) => '${m[1]},',
          )} / ${nextLevel != null ? (nextLevelXP - currentLevelXP).toString().replaceAllMapped(
            RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
            (Match m) => '${m[1]},',
          ) : 'MAX'} XP',
          style: getRegularStyle(
            fontSize: FontSize.s12,
            color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
          ),
        ),
      ],
    );
  }
}

class CircularProgressPainter extends CustomPainter {
  final double progress;
  final Color backgroundColor;
  final Color progressColor;
  final double strokeWidth;

  CircularProgressPainter({
    required this.progress,
    required this.backgroundColor,
    required this.progressColor,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;
    final rect = Rect.fromCircle(center: center, radius: radius);

    // Draw progress arc (starting from top, going clockwise)
    final progressPaint = Paint()
      ..color = progressColor
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final startAngle = -math.pi / 2; // Start from top
    final sweepAngle = 2 * math.pi * progress;

    canvas.drawArc(rect, startAngle, sweepAngle, false, progressPaint);
  }

  @override
  bool shouldRepaint(CircularProgressPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.backgroundColor != backgroundColor ||
        oldDelegate.progressColor != progressColor ||
        oldDelegate.strokeWidth != strokeWidth;
  }
}
