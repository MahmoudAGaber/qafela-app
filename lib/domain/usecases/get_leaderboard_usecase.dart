import 'package:dartz/dartz.dart';
import '../models/model.dart';
import '../repository/repository.dart';
import 'BaseUsecase.dart';

class GetLeaderboardUseCase extends BaseUsecase<List<LeaderboardEntryM>, NoParams> {
  final Repository _repository;

  GetLeaderboardUseCase(this._repository);

  @override
  Future<Either<Failture, List<LeaderboardEntryM>>> execute(NoParams params) async {
    return await _repository.getLeaderboard();
  }
}
