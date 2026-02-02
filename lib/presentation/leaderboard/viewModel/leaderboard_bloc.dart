import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dartz/dartz.dart';
import '../../../domain/usecases/get_weekly_leaderboard_usecase.dart';
import '../../../domain/usecases/BaseUsecase.dart';
import '../../../domain/repository/repository.dart';
import '../../../domain/models/model.dart';
import 'leaderboard_event.dart';
import 'leaderboard_state.dart';

class LeaderboardBloc extends Bloc<LeaderboardEvent, LeaderboardState> {
  final GetWeeklyLeaderboardUseCase _getWeeklyLeaderboardUseCase;
  final GetUserWeeklyRankUseCase _getUserWeeklyRankUseCase;
  final GetSeasonUseCase _getSeasonUseCase;
  final WithdrawWeeklyPointsUseCase _withdrawWeeklyPointsUseCase;

  LeaderboardBloc(
    this._getWeeklyLeaderboardUseCase,
    this._getUserWeeklyRankUseCase,
    this._getSeasonUseCase,
    this._withdrawWeeklyPointsUseCase,
  ) : super(const LeaderboardState.initial()) {
    on<LoadLeaderboard>(_onLoadLeaderboard);
    on<RefreshLeaderboard>(_onRefreshLeaderboard);
    on<LoadMoreLeaderboard>(_onLoadMoreLeaderboard);
    on<GetUserRank>(_onGetUserRank);
    on<WithdrawWeeklyPoints>(_onWithdrawWeeklyPoints);
  }

  Future<void> _onLoadLeaderboard(LoadLeaderboard event, Emitter<LeaderboardState> emit) async {
    emit(const LeaderboardState.loading());

    try {
      // Always fetch top 10 for display (numberOfWinners only affects rewards)
      final results = await Future.wait([
        _getWeeklyLeaderboardUseCase.execute(GetWeeklyLeaderboardParams(limit: event.limit ?? 10)),
        _getUserWeeklyRankUseCase.execute(const NoParams()),
        _getSeasonUseCase.execute(const NoParams()),
      ]);

      final weeklyLeaderboardResult = results[0] as Either<Failture, WeeklyLeaderboardM>;
      final userRankResult = results[1] as Either<Failture, UserWeeklyRankM>;
      final seasonResult = results[2] as Either<Failture, SeasonM>;

      weeklyLeaderboardResult.fold(
        (failure) => emit(LeaderboardState.error(failure.message)),
        (weeklyLeaderboard) {
          seasonResult.fold(
            (failure) => emit(LeaderboardState.error(failure.message)),
            (season) {
              userRankResult.fold(
                (failure) => emit(LeaderboardState.error(failure.message)),
                (userWeeklyRank) {
                  emit(LeaderboardState.loaded(
                    leaderboard: weeklyLeaderboard.top,
                    userRank: userWeeklyRank.rank,
                    season: season,
                    userWeeklyRank: userWeeklyRank,
                    currentPage: 1,
                    hasMore: weeklyLeaderboard.top.length >= 20,
                    isLoadingMore: false,
                    isWithdrawing: false,
                  ));
                },
              );
            },
          );
        },
      );
    } catch (e) {
      emit(LeaderboardState.error(e.toString()));
    }
  }

  Future<void> _onRefreshLeaderboard(RefreshLeaderboard event, Emitter<LeaderboardState> emit) async {
    add(const LeaderboardEvent.loadLeaderboard());
  }

  Future<void> _onLoadMoreLeaderboard(LoadMoreLeaderboard event, Emitter<LeaderboardState> emit) async {
    final currentState = state;
    if (currentState is Loaded && currentState.hasMore && !currentState.isLoadingMore) {
      emit(currentState.copyWith(isLoadingMore: true));

      final result = await _getWeeklyLeaderboardUseCase.execute(
        GetWeeklyLeaderboardParams(limit: currentState.leaderboard.length + 20),
      );
      result.fold(
        (failure) => emit(LeaderboardState.error(failure.message)),
        (newWeeklyLeaderboard) {
          final updatedLeaderboard = [...currentState.leaderboard, ...newWeeklyLeaderboard.top];
          emit(currentState.copyWith(
            leaderboard: updatedLeaderboard,
            currentPage: currentState.currentPage + 1,
            hasMore: newWeeklyLeaderboard.top.length >= 20,
            isLoadingMore: false,
          ));
        },
      );
    }
  }

  Future<void> _onGetUserRank(GetUserRank event, Emitter<LeaderboardState> emit) async {
    final currentState = state;
    if (currentState is Loaded) {
      final result = await _getUserWeeklyRankUseCase.execute(const NoParams());
      result.fold(
        (failure) => emit(LeaderboardState.error(failure.message)),
        (userWeeklyRank) {
          emit(currentState.copyWith(
            userRank: userWeeklyRank.rank,
            userWeeklyRank: userWeeklyRank,
          ));
        },
      );
    }
  }

  Future<void> _onWithdrawWeeklyPoints(WithdrawWeeklyPoints event, Emitter<LeaderboardState> emit) async {
    final currentState = state;
    if (currentState is Loaded) {
      emit(currentState.copyWith(isWithdrawing: true));

      final result = await _withdrawWeeklyPointsUseCase.execute(const NoParams());
      result.fold(
        (failure) {
          emit(currentState.copyWith(isWithdrawing: false));
          emit(LeaderboardState.error(failure.message));
        },
        (withdrawResponse) {
          // Update user weekly rank after withdrawal
          final updatedUserWeeklyRank = currentState.userWeeklyRank?.copyWith(
            points: withdrawResponse.newWeeklyPoints,
          ) ?? UserWeeklyRankM(
            username: currentState.userWeeklyRank?.username ?? '',
            points: withdrawResponse.newWeeklyPoints,
            rank: currentState.userRank,
          );

          emit(currentState.copyWith(
            userWeeklyRank: updatedUserWeeklyRank,
            isWithdrawing: false,
          ));
        },
      );
    }
  }
}

// Extension to add copyWith to UserWeeklyRankM if needed
extension UserWeeklyRankMExtension on UserWeeklyRankM {
  UserWeeklyRankM copyWith({
    String? username,
    int? points,
    int? rank,
  }) {
    return UserWeeklyRankM(
      username: username ?? this.username,
      points: points ?? this.points,
      rank: rank ?? this.rank,
    );
  }
}
