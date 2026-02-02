import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../resources/color_manager.dart';
import '../../resources/values_manager.dart';
import '../../resources/style_manager.dart';
import '../../resources/font_manager.dart';
import '../../../app/di.dart';
import '../../../app/app_prefs.dart';
import '../../../domain/repository/repository.dart';
import '../../user/viewModel/user_bloc.dart';
import '../../user/viewModel/user_event.dart';

class DailyLoginWidget extends StatefulWidget {
  const DailyLoginWidget({super.key});

  @override
  State<DailyLoginWidget> createState() => _DailyLoginWidgetState();
}

class _DailyLoginWidgetState extends State<DailyLoginWidget> {
  bool _hasShownToday = false;
  bool _isProcessing = false;

  @override
  void initState() {
    super.initState();
    _checkAndShowDailyLogin();
  }

  Future<void> _checkAndShowDailyLogin() async {
    // Check if we've already shown the daily login today
    final appPrefs = getIt<AppPrefs>();
    final lastShownDate = appPrefs.getLastDailyLoginShownDate();
    final today = DateTime.now();
    final todayStr = '${today.year}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}';
    
    if (lastShownDate == todayStr) {
      setState(() => _hasShownToday = true);
      return;
    }

    // Show daily login dialog
    await Future.delayed(const Duration(milliseconds: 500)); // Small delay after app opens
    if (mounted && !_hasShownToday) {
      _showDailyLoginDialog();
    }
  }

  Future<void> _showDailyLoginDialog() async {
    if (_isProcessing) return;
    
    setState(() => _isProcessing = true);
    
    final repository = getIt<Repository>();
    final result = await repository.dailyLogin();
    
    if (!mounted) return;
    
    setState(() => _isProcessing = false);
    
    result.fold(
      (failure) {
        // On error, don't show dialog but mark as shown to avoid repeated attempts
        final appPrefs = getIt<AppPrefs>();
        final today = DateTime.now();
        final todayStr = '${today.year}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}';
        appPrefs.setLastDailyLoginShownDate(todayStr);
        setState(() => _hasShownToday = true);
      },
      (data) {
        final streakUpdated = data['streakUpdated'] as bool;
        final xpAwarded = data['xpAwarded'] as int;
        final currentStreak = data['currentStreak'] as int;
        
        // Mark as shown
        final appPrefs = getIt<AppPrefs>();
        final today = DateTime.now();
        final todayStr = '${today.year}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}';
        appPrefs.setLastDailyLoginShownDate(todayStr);
        setState(() => _hasShownToday = true);
        
        // Refresh user data to get updated XP
        context.read<UserBloc>().add(const UserEvent.refreshUser());
        
        // Show dialog
        if (mounted && streakUpdated) {
          _showDailyLoginRewardDialog(xpAwarded, currentStreak);
        }
      },
    );
  }

  void _showDailyLoginRewardDialog(int xpAwarded, int currentStreak) {
    final theme = Theme.of(context);
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          padding: EdgeInsets.all(AppWidth.s24),
          decoration: BoxDecoration(
            color: theme.cardTheme.color ?? theme.colorScheme.surface,
            borderRadius: BorderRadius.circular(AppRadius.s20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.3),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Fire icon
              Container(
                width: AppWidth.s80,
                height: AppHeight.s80,
                decoration: BoxDecoration(
                  color: ColorManager.primary.withValues(alpha: 0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.local_fire_department,
                  size: AppSize.s40,
                  color: ColorManager.primary,
                ),
              ),
              SizedBox(height: AppHeight.s20),
              
              // Title
              Text(
                'تسجيل دخول يومي!',
                style: getBoldStyle(
                  fontSize: FontSize.s24,
                  color: theme.colorScheme.onSurface,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: AppHeight.s12),
              
              // Streak info
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppWidth.s16,
                  vertical: AppHeight.s12,
                ),
                decoration: BoxDecoration(
                  color: ColorManager.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(AppRadius.s12),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.whatshot,
                      color: ColorManager.primary,
                      size: AppSize.s20,
                    ),
                    SizedBox(width: AppWidth.s8),
                    Text(
                      'سلسلة: $currentStreak يوم',
                      style: getBoldStyle(
                        fontSize: FontSize.s16,
                        color: ColorManager.primary,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: AppHeight.s20),
              
              // XP Awarded
              Container(
                padding: EdgeInsets.all(AppWidth.s16),
                decoration: BoxDecoration(
                  color: ColorManager.success.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(AppRadius.s12),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.star,
                      color: ColorManager.success,
                      size: AppSize.s24,
                    ),
                    SizedBox(width: AppWidth.s8),
                    Text(
                      '+$xpAwarded XP',
                      style: getBoldStyle(
                        fontSize: FontSize.s20,
                        color: ColorManager.success,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: AppHeight.s24),
              
              // Close button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ColorManager.primary,
                    foregroundColor: ColorManager.white,
                    padding: EdgeInsets.symmetric(vertical: AppHeight.s16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppRadius.s12),
                    ),
                  ),
                  child: Text(
                    'ممتاز!',
                    style: getBoldStyle(
                      fontSize: FontSize.s16,
                      color: ColorManager.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // This widget doesn't render anything visible
    // It just handles the daily login logic
    return const SizedBox.shrink();
  }
}

