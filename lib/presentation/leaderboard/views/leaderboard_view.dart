import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../app/di.dart';
import '../../../domain/models/model.dart';
import '../../../domain/repository/repository.dart';
import '../../resources/color_manager.dart';
import '../../resources/values_manager.dart';
import '../../resources/style_manager.dart';
import '../../resources/font_manager.dart';
import '../viewModel/leaderboard_bloc.dart';
import '../viewModel/leaderboard_event.dart';
import '../viewModel/leaderboard_state.dart';
import '../widgets/user_rank_header_card.dart';
import '../widgets/leaderboard_entry_item.dart';
import '../widgets/current_user_rank_card.dart';

class LeaderboardView extends StatefulWidget {
  const LeaderboardView({super.key});

  @override
  State<LeaderboardView> createState() => _LeaderboardViewState();
}

class _LeaderboardViewState extends State<LeaderboardView> {
  late ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _scrollController.addListener(_onScroll);
    context.read<LeaderboardBloc>().add(const LeaderboardEvent.loadLeaderboard());
  }

  void _onScroll() {
    if (_scrollController.position.pixels >= 
        _scrollController.position.maxScrollExtent - 200) {
      final currentState = context.read<LeaderboardBloc>().state;
      if (currentState is Loaded && currentState.hasMore && !currentState.isLoadingMore) {
        context.read<LeaderboardBloc>().add(const LeaderboardEvent.loadMoreLeaderboard());
      }
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: Icon(
            Icons.arrow_back_ios_rounded,
            color: theme.iconTheme.color,
            size: AppSize.s24,
          ),
        ),
        title: Text(
          'قائمة المتصدرين',
          style: getBoldStyle(
            fontSize: FontSize.s24,
            color: theme.appBarTheme.titleTextStyle?.color ?? theme.iconTheme.color ?? Colors.white,
          ),
        ),
        centerTitle: false,
        backgroundColor: theme.appBarTheme.backgroundColor,
        elevation: 0,
      ),
      body: SafeArea(
        child: BlocBuilder<LeaderboardBloc, LeaderboardState>(
          builder: (context, state) {
            return state.when(
              initial: () => const SizedBox.shrink(),
              loading: () => _buildLoadingState(),
              loaded: (leaderboard, userRank, season, userWeeklyRank, currentPage, hasMore, isLoadingMore, isWithdrawing) => _buildLoadedContent(
                context,
                leaderboard,
                userRank,
                season,
                userWeeklyRank,
                isLoadingMore,
                isWithdrawing,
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
                context.read<LeaderboardBloc>().add(const LeaderboardEvent.refreshLeaderboard());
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
    leaderboard,
    userRank,
    season,
    userWeeklyRank,
    bool isLoadingMore,
    bool isWithdrawing,
  ) {
    final currentUserPoints = userWeeklyRank?.points ?? 0;
    final currentUsername = userWeeklyRank?.username ?? 'أنت';
    
    final currentUserInList = false; // Will be determined by userId comparison
    
    final displayEntries = leaderboard;
    
    return FutureBuilder(
      future: getIt<Repository>().getUser(),
      builder: (context, snapshot) {
        final user = snapshot.data?.fold(
          (failure) => null,
          (user) => user,
        );
        final finalCurrentUsername = user?.username ?? currentUsername;
        final finalCurrentAvatar = user?.avatarUrl ?? user?.avatar;
        final finalCurrentUserId = user?.id;
        
        // Check if current user is already in the leaderboard list by userId
        final currentUserInList = finalCurrentUserId != null && 
            leaderboard.any((entry) => entry.userId == finalCurrentUserId);
        
        return CustomScrollView(
                controller: _scrollController,
                physics: const BouncingScrollPhysics(),
                slivers: [
                  // Season Info Card
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.all(AppWidth.s16),
                      child: Card(
                        color: ColorManager.primary.withOpacity(0.1),
                        child: Padding(
                          padding: EdgeInsets.all(AppWidth.s12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'موسم ${season.id}',
                                style: getBoldStyle(
                                  fontSize: FontSize.s18,
                                  color: ColorManager.primary,
                                ),
                              ),
                              SizedBox(height: AppHeight.s8),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'بداية الأسبوع',
                                        style: getRegularStyle(
                                          fontSize: FontSize.s12,
                                          color: ColorManager.white,
                                        ),
                                      ),
                                      Text(
                                        _formatDate(season.startAt),
                                        style: getMediumStyle(
                                          fontSize: FontSize.s14,
                                          color: ColorManager.white,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'نهاية الأسبوع',
                                        style: getRegularStyle(
                                          fontSize: FontSize.s12,
                                          color: ColorManager.white,
                                        ),
                                      ),
                                      Text(
                                        _formatDate(season.endAt),
                                        style: getMediumStyle(
                                          fontSize: FontSize.s14,
                                          color: ColorManager.white,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              if (season.finalized) ...[
                                SizedBox(height: AppHeight.s8),
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: AppWidth.s8,
                                    vertical: AppHeight.s4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: ColorManager.error.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(AppRadius.s4),
                                  ),
                                  child: Text(
                                    'تم إنهاء الموسم',
                                    style: getBoldStyle(
                                      fontSize: FontSize.s12,
                                      color: ColorManager.error,
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  
                  // Gold Rank Header Card (First Image) - Smaller
                  SliverToBoxAdapter(
                    child: UserRankHeaderCard(
                      userRank: userRank,
                      totalPlayers: leaderboard.length,
                    ),
                  ),
                  
                  // Leaderboard List Title with Withdraw Button (if winner)
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: AppWidth.s16,
                        vertical: AppHeight.s8,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Withdraw Button (if user has points and season finalized)
                          if (season.finalized && currentUserPoints > 0)
                            ElevatedButton.icon(
                              onPressed: isWithdrawing
                                  ? null
                                  : () {
                                      context.read<LeaderboardBloc>().add(
                                            const LeaderboardEvent.withdrawWeeklyPoints(),
                                          );
                                    },
                              icon: isWithdrawing
                                  ? SizedBox(
                                      width: AppSize.s16,
                                      height: AppSize.s16,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        color: ColorManager.white,
                                      ),
                                    )
                                  : Icon(
                                      Icons.account_balance_wallet,
                                      size: AppSize.s16,
                                      color: ColorManager.white,
                                    ),
                              label: Text(
                                isWithdrawing
                                    ? 'جارٍ السحب...'
                                    : 'سحب النقاط',
                                style: getMediumStyle(
                                  fontSize: FontSize.s12,
                                  color: ColorManager.white,
                                ),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: ColorManager.primary,
                                foregroundColor: ColorManager.white,
                                padding: EdgeInsets.symmetric(
                                  horizontal: AppWidth.s12,
                                  vertical: AppHeight.s8,
                                ),
                              ),
                            )
                          else
                            const SizedBox.shrink(),
                          // Title
                          Text(
                            'أفضل اللاعبين هذا الأسبوع',
                            style: getBoldStyle(
                              fontSize: FontSize.s18,
                              color: ColorManager.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  
                  // Leaderboard List
                  SliverPadding(
                    padding: EdgeInsets.symmetric(horizontal: AppWidth.s16),
                    sliver: SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          // Show loading indicator if loading more
                          if (index == displayEntries.length) {
                            if (isLoadingMore) {
                              return Padding(
                                padding: EdgeInsets.all(AppWidth.s16),
                                child: Center(
                                  child: CircularProgressIndicator(
                                    color: ColorManager.primary,
                                  ),
                                ),
                              );
                            }
                            // If current user is NOT in list, show them at bottom
                            if (!currentUserInList && userRank > 0 && finalCurrentUserId != null) {
                              return LeaderboardEntryItem(
                                entry: LeaderboardEntryM(
                                  rank: userRank,
                                  userId: finalCurrentUserId,
                                  username: finalCurrentUsername,
                                  fullName: user?.fullName,
                                  avatarUrl: finalCurrentAvatar,
                                  points: currentUserPoints,
                                ),
                                rank: userRank,
                                isCurrentUser: true, // Highlight with border
                                location: null,
                              );
                            }
                            return const SizedBox.shrink();
                          }
                          
                          final entry = displayEntries[index];
                          // Check if this entry is the current user by userId
                          final isCurrentUserEntry = finalCurrentUserId != null && 
                              entry.userId == finalCurrentUserId;
                          
                          // Add location for rank 1 (mock data - should come from API)
                          final location = entry.rank == 1 ? "الرياض" : null;
                          return LeaderboardEntryItem(
                            entry: entry,
                            rank: entry.rank,
                            isCurrentUser: isCurrentUserEntry, // Highlight current user in list
                            location: location,
                          );
                        },
                        childCount: displayEntries.length + 
                          (isLoadingMore ? 1 : 0) + 
                          (!currentUserInList && userRank > 0 ? 1 : 0),
                      ),
                    ),
                  ),
                ],
        );
      },
    );
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = date.difference(now);

    if (difference.inDays == 0) {
      return 'اليوم';
    } else if (difference.inDays == 1) {
      return 'غداً';
    } else if (difference.inDays == -1) {
      return 'أمس';
    } else if (difference.inDays > 1 && difference.inDays <= 7) {
      return 'بعد ${difference.inDays} أيام';
    } else {
      return '${date.day}/${date.month}/${date.year}';
    }
  }
}
