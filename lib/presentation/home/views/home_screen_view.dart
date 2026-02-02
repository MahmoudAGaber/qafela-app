import 'package:dartz/dartz.dart' show Either;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../app/di.dart';
import '../../../app/extenstion.dart';
import '../../../domain/repository/repository.dart';
import '../../../domain/usecases/get_qafala_usecase.dart';
import '../../../domain/usecases/BaseUsecase.dart';
import '../../resources/color_manager.dart';
import '../../resources/values_manager.dart';
import '../../resources/style_manager.dart';
import '../../resources/font_manager.dart';
import '../../resources/assets_manager.dart';
import '../../resources/routes.dart';
import '../viewModel/home_state.dart';
import '../widgets/game_header.dart';
import '../widgets/user_stats.dart';
import '../widgets/nav_card.dart';
import '../widgets/drop_section.dart';
import '../widgets/weeklyWinnerSection.dart';
import '../../leaderboard/widgets/leaderboard_preview.dart';
import '../viewModel/home_bloc.dart';
import '../viewModel/home_event.dart';
import '../../../domain/models/leaderboard_entry.dart';
import '../../../domain/models/model.dart';
import '../../user/viewModel/user_bloc.dart';
import '../../user/viewModel/user_state.dart' as user_state;

class HomeScreenView extends StatefulWidget {
  const HomeScreenView({super.key});

  @override
  State<HomeScreenView> createState() => _HomeScreenViewState();
}

class _HomeScreenViewState extends State<HomeScreenView> {
  late Future<Either<Failture, QafalaM>> _qafalaFuture;

  @override
  void initState() {
    super.initState();
    // Load data when screen initializes
    context.read<HomeBloc>().add(const HomeEvent.loadData());
    _qafalaFuture = getIt<GetQafalaUseCase>().execute(const NoParams());
  }

  // Mock data for development
  final mockLeaderboard = [
    LeaderboardEntry(rank: 1, userId: "mock1", username: "خالد يوسف", points: 15000),
    LeaderboardEntry(rank: 2, userId: "mock2", username: "منى سعيد", points: 14800),
    LeaderboardEntry(rank: 3, userId: "mock3", username: "عمر علي", points: 14200),
  ];

  final mockDropItems = [
    DropItemM(
      id: "1",
      name: "صندوق ذهبي نادر",
      price: 100,
      stock: 3,
      maxStock: 50,
      icon: "📦",
      type: "points",
      rarity: ItemRarity.rare,
      pointsValue: 200,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: BlocBuilder<HomeBloc, HomeState>(
          builder: (context, state) {
            return state.when(
              initial: () => _buildLoadingState(),
              loading: () => _buildLoadingState(),
              loaded: (
                user,
                wallet,
                dropItems,
                leaderboard,
                weeklyLeaderboard,
                lastWeekWinner,
                dropSession,
                gameStats,
                currentPage,
                hasMore,
                isLoadingMore,
              ) => _buildLoadedContent(
                    context,
                    user,
                    wallet,
                    dropItems,
                    leaderboard,
                    weeklyLeaderboard,
                    lastWeekWinner,
                    dropSession,
                    gameStats,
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
    final theme = Theme.of(context);
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline,
            color: ColorManager.error,
            size: AppSize.s64,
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
              context.read<HomeBloc>().add(const HomeEvent.loadData());
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: theme.colorScheme.primary,
              foregroundColor: theme.colorScheme.onPrimary,
            ),
            child: const Text('إعادة المحاولة'),
          ),
        ],
      ),
    );
  }

  Widget _buildLoadedContent(
    BuildContext context,
    user,
    wallet,
    dropItems,
    leaderboard,
    weeklyLeaderboard,
    lastWeekWinner,
    dropSession,
    gameStats,
  ) {
    // Get user data from UserBloc (primary source)
    return BlocBuilder<UserBloc, user_state.UserState>(
      builder: (context, userState) {
        // Extract user data from UserBloc
        final userBlocUser = userState is user_state.Loaded ? userState.user : null;
        
        // Use UserBloc data first, then fallback to HomeBloc data, then defaults
        final username = userBlocUser?.username ?? user?.username ?? "أحمد محمد";
        final currentUserLevel = userBlocUser?.level ?? user?.level ?? 5;
        final currentUserPoints = userBlocUser?.points ?? user?.points ?? wallet?.points.toInt() ?? 12450;
        
        // Use user rank first, then gameStats currentRank, then default
        final currentUserRank = userBlocUser?.rank ?? user?.rank ?? gameStats?.currentRank ?? 42;
    
    // Drop session data (fallback when qafala is unavailable)
    final fallbackTargetTime = dropSession.endTime;
    // Parse session id to int, or use default
    final sessionNumber = dropSession.id.isNotEmpty
        ? (int.tryParse(dropSession.id) ?? 45)
        : 45;
    
    // Leaderboard data - convert LeaderboardEntryM to LeaderboardEntry
    // Use weekly leaderboard if available, otherwise use legacy leaderboard
    final leaderboardEntries = weeklyLeaderboard?.top ?? leaderboard;
    final List<LeaderboardEntry> topLeaderboard = leaderboardEntries.isNotEmpty 
        ? leaderboardEntries.take(3).map<LeaderboardEntry>((e) => LeaderboardEntry(
            rank: e.rank,
            userId: e.userId,
            username: e.fullName ?? e.username, // Display name
            points: e.points,
            avatar: e.avatarUrl ?? e.avatar,
          )).toList()
        : mockLeaderboard;

    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        // Header
        SliverToBoxAdapter(
          child: GameHeader(logoPath: "assets/images/Logo.jpg"),
        ),
        
        // User Stats Card
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppWidth.s16,
              vertical: AppHeight.s16,
            ),
            child: UserStats(
              username: username,
              points: currentUserPoints,
              localRank: currentUserRank,
              level: currentUserLevel,
            ),
          ),
        ),
        
        // Quick Actions Section
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.only(
              left: AppWidth.s16,
              right: AppWidth.s16,
              bottom: AppHeight.s8,
            ),
            child: Text(
              "القائمة السريعة",
              style: getBoldStyle(
                fontSize: FontSize.s18,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
          ),
        ),
        
        // Quick Actions
        SliverToBoxAdapter(
          child: _buildQuickActionsSection(),
        ),
        
        SliverToBoxAdapter(
          child: SizedBox(height: AppHeight.s16),
        ),
        
        // Drop Section
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: AppWidth.s16),
            child: FutureBuilder<Either<Failture, QafalaM>>(
              future: _qafalaFuture,
              builder: (context, snapshot) {
                QafalaM? qafala;
                if (snapshot.hasData) {
                  qafala = snapshot.data!.fold((_) => null, (data) => data);
                }

                final isActive = qafala?.isActive ?? dropSession.isActive;
                final targetTime = isActive
                    ? (qafala?.endAt ?? fallbackTargetTime)
                    : (qafala?.startAt ?? DateTime.now().add(const Duration(hours: 1)));
                final qafalaName = qafala?.template?.name ?? '';
                final qafalaImageUrl = qafala?.template?.imageUrl?.toNetworkImageUrl();

                return DropSection(
                  isActive: isActive,
                  targetTime: targetTime,
                  currentItems: dropItems.isNotEmpty ? dropItems : mockDropItems,
                  sessionNumber: sessionNumber,
                  qafalaName: qafalaName,
                  qafalaImageUrl: qafalaImageUrl,
                );
              },
            ),
          ),
        ),
        
        SliverToBoxAdapter(
          child: SizedBox(height: AppHeight.s16),
        ),
        
        // Weekly Winner Section
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: AppWidth.s16),
            child: WeeklyWinnerSection(
              lastWeekWinner: lastWeekWinner,
            ),
          ),
        ),
        
        SliverToBoxAdapter(
          child: SizedBox(height: AppHeight.s16),
        ),
        
        // Leaderboard Preview
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: AppWidth.s16),
            child: FutureBuilder(
              future: getIt<Repository>().getUser(),
              builder: (context, snapshot) {
                final user = snapshot.data?.fold(
                  (failure) => null,
                  (user) => user,
                );
                final userName = user?.username ?? "أنت";
                
                // Get user's weekly rank
                return FutureBuilder(
                  future: getIt<Repository>().getUserWeeklyRank(),
                  builder: (context, rankSnapshot) {
                    final userWeeklyRank = rankSnapshot.data?.fold(
                      (failure) => null,
                      (rank) => rank,
                    );
                    final userRank = userWeeklyRank?.rank ?? currentUserRank;
                    final userPoints = userWeeklyRank?.points ?? currentUserPoints;
                    final userId = user?.id;
                    
                    return LeaderboardPreview(
                      entries: topLeaderboard,
                      currentUserRank: userRank,
                      currentUserPoints: userPoints,
                      currentUserName: userName,
                      currentUserId: userId,
                    );
                  },
                );
              },
            ),
          ),
        ),
        
        // Bottom spacing
        SliverToBoxAdapter(
          child: SizedBox(height: AppHeight.s80),
        ),
      ],
    );
      },
    );
  }

  Widget _buildQuickActionsSection() {
    final actions = [
      {"icon": ImageAssets.mokyda, "label": "المقايس", "route": Routes.barter},
      {"icon": ImageAssets.treasure, "label": "رصيدك", "route": Routes.wallet},
      {"icon": ImageAssets.tint, "label": "صفحتي", "route": Routes.profile},
      {"icon": ImageAssets.topRanking, "label": "الترتيب", "route": Routes.leaderboard},
      {"icon": ImageAssets.qafala, "label": "القافلة", "route": Routes.drop},
      {"icon": ImageAssets.qafala, "label": "سجل القوافل", "route": Routes.dropHistory},
    ];

    return SizedBox(
      height: AppHeight.s100,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: actions.length,
        itemBuilder: (context, index) {
          final action = actions[index];
          return NavCard(
            icon: action["icon"] as String,
            label: action["label"] as String,
            route: action["route"] as String,
          );
        },
      ),
    );
  }
}
