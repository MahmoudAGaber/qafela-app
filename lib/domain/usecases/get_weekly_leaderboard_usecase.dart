import 'package:dartz/dartz.dart';
import '../models/model.dart';
import '../repository/repository.dart';
import 'BaseUsecase.dart';

class GetWeeklyLeaderboardUseCase extends BaseUsecase<WeeklyLeaderboardM, GetWeeklyLeaderboardParams> {
  final Repository _repository;

  GetWeeklyLeaderboardUseCase(this._repository);

  @override
  Future<Either<Failture, WeeklyLeaderboardM>> execute(GetWeeklyLeaderboardParams params) async {
    return await _repository.getWeeklyLeaderboard(limit: params.limit);
  }
}

class GetWeeklyLeaderboardParams {
  final int? limit;

  const GetWeeklyLeaderboardParams({this.limit});
}

class GetUserWeeklyRankUseCase extends BaseUsecase<UserWeeklyRankM, NoParams> {
  final Repository _repository;

  GetUserWeeklyRankUseCase(this._repository);

  @override
  Future<Either<Failture, UserWeeklyRankM>> execute(NoParams params) async {
    return await _repository.getUserWeeklyRank();
  }
}

class GetSeasonUseCase extends BaseUsecase<SeasonM, NoParams> {
  final Repository _repository;

  GetSeasonUseCase(this._repository);

  @override
  Future<Either<Failture, SeasonM>> execute(NoParams params) async {
    return await _repository.getCurrentSeason();
  }
}

class WithdrawWeeklyPointsUseCase extends BaseUsecase<WithdrawResponseM, NoParams> {
  final Repository _repository;

  WithdrawWeeklyPointsUseCase(this._repository);

  @override
  Future<Either<Failture, WithdrawResponseM>> execute(NoParams params) async {
    return await _repository.withdrawWeeklyPoints();
  }
}
