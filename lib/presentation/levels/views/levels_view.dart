import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../resources/color_manager.dart';
import '../../resources/values_manager.dart';
import '../../resources/style_manager.dart';
import '../../resources/font_manager.dart';
import '../viewModel/levels_bloc.dart';
import '../viewModel/levels_event.dart';
import '../viewModel/levels_state.dart';
import '../widgets/current_level_progress.dart';
import '../widgets/level_path_timeline.dart';
import '../../../domain/models/model.dart';

class LevelsView extends StatelessWidget {
  const LevelsView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
        leading: Container(
          margin: EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: ColorManager.secondaryDark,
            shape: BoxShape.circle,
          ),
          child: IconButton(
            onPressed: () => context.pop(),
            icon: Icon(
              Icons.arrow_forward_ios_rounded,
              color: ColorManager.primary,
              size: 20,
            ),
            padding: EdgeInsets.zero,
          ),
        ),
        centerTitle: true,
        title: Text(
          'المستويات',
          style: getBoldStyle(
            fontSize: FontSize.s24,
            color: theme.colorScheme.onSurface,
          ),
        ),
      ),
      body: SafeArea(
        child: BlocBuilder<LevelsBloc, LevelsState>(
          builder: (context, state) {
            return state.when(
              initial: () {
                context.read<LevelsBloc>().add(const LevelsEvent.loadLevels());
                return Center(
                  child: CircularProgressIndicator(
                    color: ColorManager.primary,
                  ),
                );
              },
              loading: () => Center(
                child: CircularProgressIndicator(
                  color: ColorManager.primary,
                ),
              ),
              loaded: (levels, currentLevel, currentPoints, gameStats, wallet, maxLevelXP) {
                final currentLevelData = levels.firstWhere(
                  (l) => l.level == currentLevel,
                  orElse: () => levels.first,
                );

                LevelM? nextLevelData;
                try {
                  nextLevelData = levels.firstWhere(
                    (l) => l.level == currentLevel + 1,
                  );
                } catch (e) {
                  nextLevelData = null;
                }

                return CustomScrollView(
                  physics: const BouncingScrollPhysics(),
                  slivers: [

                    // Current Level Progress Section
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: AppWidth.s24,
                          vertical: AppHeight.s32,
                        ),
                        child: CurrentLevelProgress(
                          currentLevel: currentLevelData,
                          currentPoints: currentPoints,
                          nextLevel: nextLevelData,
                          maxLevelXP: maxLevelXP ?? 12000,
                        ),
                      ),
                    ),

                    // Level Path Timeline Section
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: AppWidth.s16,
                          vertical: AppHeight.s24,
                        ),
                        child: LevelPathTimeline(
                          levels: levels,
                          currentLevel: currentLevel,
                        ),
                      ),
                    ),

                    // Bottom spacing
                    SliverToBoxAdapter(
                      child: SizedBox(height: AppHeight.s32),
                    ),
                  ],
                );
              },
              error: (message) => Center(
                child: Padding(
                  padding: EdgeInsets.all(AppWidth.s24),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.error_outline,
                        size: AppSize.s64,
                        color: ColorManager.error,
                      ),
                      SizedBox(height: AppHeight.s16),
                      Text(
                        message,
                        style: getRegularStyle(
                          fontSize: FontSize.s16,
                          color: theme.colorScheme.onSurface,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: AppHeight.s24),
                      ElevatedButton(
                        onPressed: () {
                          context.read<LevelsBloc>().add(const LevelsEvent.loadLevels());
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: theme.colorScheme.primary,
                          foregroundColor: theme.colorScheme.onPrimary,
                        ),
                        child: const Text('إعادة المحاولة'),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
