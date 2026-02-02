import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../resources/color_manager.dart';
import '../../resources/values_manager.dart';
import '../../resources/style_manager.dart';
import '../../resources/font_manager.dart';
import '../viewModel/profile_bloc.dart';
import '../viewModel/profile_event.dart';
import '../viewModel/profile_state.dart';
import '../widgets/profile_header.dart';
import '../widgets/level_progress_card.dart';
import '../widgets/statistics_cards.dart';
import '../widgets/activity_statistics_section.dart';
import '../../user/viewModel/user_bloc.dart';
import '../../user/viewModel/user_state.dart' as user_state;
import '../../../domain/repository/repository.dart';
import '../../../app/di.dart';
import '../../../domain/models/model.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  List<LevelM>? _levels;

  @override
  void initState() {
    super.initState();
    _loadLevels();
  }

  Future<void> _loadLevels() async {
    final repository = getIt<Repository>();
    final result = await repository.getLevels();
    result.fold(
      (failure) => null,
      (levels) {
        if (mounted) {
          setState(() => _levels = levels);
        }
      },
    );
  }

  String _getLevelTitle(int level) {
    if (_levels != null) {
      final levelData = _levels!.firstWhere(
        (l) => l.level == level,
        orElse: () => _levels!.first,
      );
      return levelData.title;
    }
    // Fallback titles
    if (level >= 10) return 'رحالة خالد';
    if (level >= 7) return 'رحالة أسطوري';
    if (level >= 5) return 'رحالة خبير';
    if (level >= 3) return 'رحالة نشط';
    return 'رحالة جديد';
  }

  int _getNextLevelXPRequired(int currentLevel) {
    if (_levels != null) {
      final nextLevel = _levels!.firstWhere(
        (l) => l.level == currentLevel + 1,
        orElse: () => _levels!.last,
      );
      return nextLevel.xpRequired;
    }
    // Fallback calculation
    return currentLevel * 1000;
  }

  int _getCurrentLevelXPRequired(int currentLevel) {
    if (_levels != null) {
      final currentLevelData = _levels!.firstWhere(
        (l) => l.level == currentLevel,
        orElse: () => _levels!.first,
      );
      return currentLevelData.xpRequired;
    }
    // Fallback calculation
    return (currentLevel - 1) * 1000;
  }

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
          'صفحتي',
          style: getBoldStyle(
            fontSize: FontSize.s24,
            color: theme.appBarTheme.titleTextStyle?.color ?? theme.iconTheme.color ?? Colors.white,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(
              Icons.settings_rounded,
              color: theme.iconTheme.color,
              size: AppSize.s24,
            ),
            onPressed: () {
              context.push('/settings');
            },
          ),
        ],
        elevation: 0,
      ),
      body: SafeArea(
        child: BlocBuilder<ProfileBloc, ProfileState>(
          builder: (context, state) {
            return state.when(
              initial: () => const SizedBox.shrink(),
              loading: () => _buildLoadingState(),
              loaded: (user, gameStats, wallet, isUpdating) => _buildLoadedContent(
                context,
                user,
                gameStats,
                wallet,
              ),
              error: (message) => _buildErrorState(context, message),
            );
          },
        ),
      ),
    );
  }

  Widget _buildLoadingState() {
    return Center(
      child: CircularProgressIndicator(
        color: ColorManager.primary,
      ),
    );
  }

  Widget _buildErrorState(BuildContext context, String message) {
    return Center(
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
                context.read<ProfileBloc>().add(const ProfileEvent.refreshProfile());
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: ColorManager.primary,
                foregroundColor: ColorManager.white,
              ),
              child: const Text('إعادة المحاولة'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoadedContent(
    BuildContext context,
    user,
    gameStats,
    wallet,
  ) {
    // Get user data from UserBloc (primary source)
    return BlocBuilder<UserBloc, user_state.UserState>(
      builder: (context, userState) {
        // Extract user data from UserBloc
        final userBlocUser = userState is user_state.Loaded ? userState.user : null;
        
        // Use UserBloc data first, then fallback to ProfileBloc data
        final username = userBlocUser?.fullName ?? user.fullName;
        final displayUsername = userBlocUser?.username ?? (user.email?.split('@').first ?? user.username);
        final avatar = userBlocUser?.avatarUrl ?? userBlocUser?.avatar ?? user.avatar;
        
        // Get level and XP from UserBloc (XP-based system)
        final currentLevel = userBlocUser?.level ?? user.level ?? 1;
        final userXP = userBlocUser?.xp ?? user.xp ?? 0;
        final userXPToNext = userBlocUser?.xpToNext ?? user.xpToNext ?? 100;
        
        // Calculate total XP (current level XP required + user's current XP)
        final currentLevelXPRequired = _getCurrentLevelXPRequired(currentLevel);
        final totalXP = currentLevelXPRequired + userXP;
        
        // Get next level XP requirement
        final nextLevelXPRequired = _getNextLevelXPRequired(currentLevel);
        final xpNeededForNextLevel = nextLevelXPRequired - currentLevelXPRequired;
        
        // Calculate XP progress within current level
        final currentLevelXP = userXP; // XP within current level
        final levelTitle = _getLevelTitle(currentLevel);
    
    // Mock statistics (should come from API)
    final goldenAwards = 24;
    final caravanParticipations = gameStats?.totalDrops ?? 48;
    final completedTrades = 156; // Should come from API
    final receivedAwards = 12; // Should come from API
    final joinDate = DateTime(2023, 1); // Should come from user model

    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        // Profile Header (Avatar, Name, Username)
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: AppHeight.s24),
            child: ProfileHeader(
              avatar: avatar,
              name: username,
              username: displayUsername,
            ),
          ),
        ),
        
        // Level/XP Progress Card
        SliverToBoxAdapter(
          child: LevelProgressCard(
            currentLevel: currentLevel,
            currentXP: currentLevelXP,
            nextLevelXP: xpNeededForNextLevel,
            totalXP: totalXP.toInt(),
            levelTitle: levelTitle,
          ),
        ),
        
        SliverToBoxAdapter(
          child: SizedBox(height: AppHeight.s24),
        ),
        
        // Statistics Cards
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: AppWidth.s16),
            child: StatisticsCards(
              goldenAwards: goldenAwards,
              totalPoints: userBlocUser?.points ?? user.points ?? 0,
            ),
          ),
        ),
        
        SliverToBoxAdapter(
          child: SizedBox(height: AppHeight.s24),
        ),
        
        // Activity Statistics
        SliverToBoxAdapter(
          child: ActivityStatisticsSection(
            caravanParticipations: caravanParticipations,
            completedTrades: completedTrades,
            receivedAwards: receivedAwards,
            joinDate: joinDate,
          ),
        ),
        
        // Bottom spacing
        SliverToBoxAdapter(
          child: SizedBox(height: AppHeight.s32),
        ),
      ],
    );
      },
    );
  }

}
