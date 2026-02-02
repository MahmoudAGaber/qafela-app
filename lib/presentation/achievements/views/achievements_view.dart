import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../resources/color_manager.dart';
import '../../resources/values_manager.dart';
import '../../resources/style_manager.dart';
import '../../resources/font_manager.dart';
import '../viewModel/achievements_bloc.dart';
import '../viewModel/achievements_event.dart';
import '../viewModel/achievements_state.dart';
import '../widgets/achievement_progress_indicator.dart';
import '../widgets/achievement_card.dart';
import '../widgets/challenge_card.dart';
import '../../../domain/models/model.dart';

class AchievementsView extends StatelessWidget {
  const AchievementsView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: theme.appBarTheme.backgroundColor,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_rounded,
            color: theme.iconTheme.color,
            size: AppSize.s24,
          ),
          onPressed: () => context.pop(),
        ),
        title: Text(
          'الإنجازات',
          style: getBoldStyle(
            fontSize: FontSize.s24,
            color: theme.appBarTheme.titleTextStyle?.color ?? theme.iconTheme.color ?? Colors.white,
          ),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: BlocBuilder<AchievementsBloc, AchievementsState>(
        builder: (context, state) {
          return state.when(
            initial: () {
              context.read<AchievementsBloc>().add(const AchievementsEvent.loadAchievements());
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
            loaded: (completed, challenges, total, count, showCompleted) => _buildContent(
              context,
              completed,
              challenges,
              total,
              count,
              showCompleted,
            ),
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
                        color: ColorManager.white,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: AppHeight.s24),
                    ElevatedButton(
                      onPressed: () {
                        context.read<AchievementsBloc>().add(const AchievementsEvent.loadAchievements());
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: ColorManager.primary,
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
    );
  }

  Widget _buildContent(
    BuildContext context,
    List<AchievementM> completed,
    List<ChallengeM> challenges,
    int total,
    int count,
    bool showCompleted,
  ) {
    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        // Progress Indicator
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.all(AppWidth.s16),
            child: AchievementProgressIndicator(
              completedCount: count,
              totalCount: total,
            ),
          ),
        ),

        // Title
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: AppWidth.s16),
            child: Text(
              'مستكشف الصحراء',
              style: getBoldStyle(
                fontSize: FontSize.s24,
                color: ColorManager.white,
              ),
            ),
          ),
        ),

        SliverToBoxAdapter(
          child: SizedBox(height: AppHeight.s16),
        ),

        // Tabs
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: AppWidth.s16),
            child: Row(
              children: [
                Expanded(
                  child: _buildTab(
                    context,
                    'الإنجازات القادمة',
                    !showCompleted,
                    () {
                      context.read<AchievementsBloc>().add(
                        const AchievementsEvent.setTab(showCompleted: false),
                      );
                    },
                  ),
                ),
                SizedBox(width: AppWidth.s12),
                Expanded(
                  child: _buildTab(
                    context,
                    'الإنجازات المكتملة',
                    showCompleted,
                    () {
                      context.read<AchievementsBloc>().add(
                        const AchievementsEvent.setTab(showCompleted: true),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),

        SliverToBoxAdapter(
          child: SizedBox(height: AppHeight.s24),
        ),

        // Content based on selected tab
        if (showCompleted) ...[
          // Recently Completed Header
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: AppWidth.s16),
              child: Row(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: AppWidth.s8,
                      vertical: AppHeight.s4,
                    ),
                    decoration: BoxDecoration(
                      color: ColorManager.primaryLight,
                      borderRadius: BorderRadius.circular(AppRadius.s8),
                    ),
                    child: Text(
                      '${completed.where((a) => a.isNew).length} جديدة',
                      style: getBoldStyle(
                        fontSize: FontSize.s12,
                        color: ColorManager.secondaryDark,
                      ),
                    ),
                  ),
                  SizedBox(width: AppWidth.s8),
                  Text(
                    'المكتملة حديثاً',
                    style: getBoldStyle(
                      fontSize: FontSize.s18,
                      color: ColorManager.white,
                    ),
                  ),
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: SizedBox(height: AppHeight.s16),
          ),

          // Completed Achievements List
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                return Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppWidth.s16),
                  child: AchievementCard(
                    achievement: completed[index],
                  ),
                );
              },
              childCount: completed.length,
            ),
          ),
        ] else ...[
          // Upcoming Challenges List
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                return Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppWidth.s16),
                  child: ChallengeCard(
                    challenge: challenges[index],
                  ),
                );
              },
              childCount: challenges.length,
            ),
          ),
        ],

        SliverToBoxAdapter(
          child: SizedBox(height: AppHeight.s32),
        ),
      ],
    );
  }

  Widget _buildTab(
    BuildContext context,
    String title,
    bool isSelected,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          vertical: AppHeight.s12,
        ),
        decoration: BoxDecoration(
          color: isSelected
              ? ColorManager.primaryLight
              : ColorManager.secondaryDark,
          borderRadius: BorderRadius.circular(AppRadius.s12),
        ),
        child: Text(
          title,
          style: getBoldStyle(
            fontSize: FontSize.s14,
            color: isSelected
                ? ColorManager.secondaryDark
                : ColorManager.white,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}

