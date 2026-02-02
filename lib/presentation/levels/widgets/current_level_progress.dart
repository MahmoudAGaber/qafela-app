import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../../resources/color_manager.dart';
import '../../resources/values_manager.dart';
import '../../resources/style_manager.dart';
import '../../resources/font_manager.dart';
import '../../../domain/models/model.dart';

class CurrentLevelProgress extends StatelessWidget {
  final LevelM currentLevel;
  final int currentPoints;
  final LevelM? nextLevel;
  final int maxLevelXP;

  const CurrentLevelProgress({
    super.key,
    required this.currentLevel,
    required this.currentPoints,
    this.nextLevel,
    this.maxLevelXP = 12000,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    // Calculate progress within current level using XP
    // currentPoints is total XP (current level xpRequired + user's current XP)
    final currentLevelXPRequired = currentLevel.xpRequired; // Level 1 = 0, Level 2 = 100, etc.
    final nextLevelXPRequired = nextLevel?.xpRequired ?? currentLevelXPRequired;
    final totalXP = currentPoints; // Total XP = currentLevelXPRequired + userXP
    
    // Calculate XP within current level (for display)
    final xpInCurrentLevel = totalXP - currentLevelXPRequired;
    
    // Calculate XP needed for next level
    final xpNeededForNextLevel = nextLevelXPRequired - currentLevelXPRequired;
    
    // Calculate progress: how much XP we have in current level / XP needed for next level
    final levelProgress = nextLevel != null && xpNeededForNextLevel > 0
        ? (xpInCurrentLevel / xpNeededForNextLevel).clamp(0.0, 1.0)
        : 1.0;
    
    // Calculate remaining XP needed to reach next level
    final remainingXP = nextLevel != null
        ? (xpNeededForNextLevel - xpInCurrentLevel).clamp(0, xpNeededForNextLevel)
        : 0;

    return Column(
      children: [
        // Large Circular Progress Indicator
        SizedBox(
          width: 180,
          height: 180,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Outer ring for progress
              SizedBox(
                width: 180,
                height: 180,
                child: CustomPaint(
                  painter: CircularProgressPainter(
                    progress: levelProgress,
                    backgroundColor: Colors.transparent,
                    progressColor: ColorManager.primary,
                    strokeWidth: 12,
                  ),
                ),
              ),
              
              // Inner dark brown circle with level icon
              Container(
                width: 140,
                height: 140,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: ColorManager.secondaryDark,
                ),
                child: Icon(
                  _getLevelIcon(currentLevel.level),
                  color: ColorManager.primary,
                  size: 48,
                ),
              ),
            ],
          ),
        ),
        
        SizedBox(height: AppHeight.s16),
        
        // Level Number Button (Gold with dark brown text)
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: AppWidth.s16,
            vertical: AppHeight.s8,
          ),
          decoration: BoxDecoration(
            color: ColorManager.primary,
            borderRadius: BorderRadius.circular(9999),
          ),
          child: Text(
            'المستوى ${currentLevel.level}',
            style: getBoldStyle(
              fontSize: FontSize.s14,
              color: ColorManager.secondaryDark,
            ),
          ),
        ),
        
        SizedBox(height: AppHeight.s12),
        
        // Level Title - Large white bold text
        Text(
          currentLevel.title,
          style: getBoldStyle(
            fontSize: FontSize.s24,
            color: theme.colorScheme.onSurface,
          ),
        ),
        
        SizedBox(height: AppHeight.s16),
        
        // Progress Bar with lightning bolt
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: AppWidth.s16,
            vertical: AppHeight.s12,
          ),
          decoration: BoxDecoration(
            color: ColorManager.secondaryDark,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              // Progress bar row
              Row(
                children: [
                  // Remaining XP on left
                  Text(
                    'باقي ${remainingXP.toString().replaceAllMapped(
                      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
                      (Match m) => '${m[1]},',
                    )} XP',
                    style: getRegularStyle(
                      fontSize: FontSize.s14,
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                  SizedBox(width: AppWidth.s8),
                  // Progress bar in the middle
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: Container(
                        height: 6,
                        decoration: BoxDecoration(
                          color: ColorManager.darkGrey.withValues(alpha: 0.3),
                        ),
                        child: FractionallySizedBox(
                          alignment: Alignment.centerRight,
                          widthFactor: levelProgress,
                          child: Container(
                            decoration: BoxDecoration(
                              color: ColorManager.primary,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: AppWidth.s8),
                  // XP info on right (XP needed for next / Max level XP)
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'XP ${xpNeededForNextLevel.toString().replaceAllMapped(
                          RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
                          (Match m) => '${m[1]},',
                        )} / ${maxLevelXP.toString().replaceAllMapped(
                          RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
                          (Match m) => '${m[1]},',
                        )}',
                        style: getRegularStyle(
                          fontSize: FontSize.s14,
                          color: theme.colorScheme.onSurface,
                        ),
                      ),
                      SizedBox(width: AppWidth.s4),
                      Icon(
                        Icons.bolt_rounded,
                        color: ColorManager.primary,
                        size: 16,
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
  
  IconData _getLevelIcon(int level) {
    switch (level) {
      case 1:
        return Icons.flag_rounded;
      case 2:
        return Icons.explore_rounded; // Compass/Traveler
      case 3:
        return Icons.flight_rounded;
      case 4:
        return Icons.shield_rounded;
      case 5:
        return Icons.workspace_premium_rounded; // Crown
      default:
        return Icons.star_rounded;
    }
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

