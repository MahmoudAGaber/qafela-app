import 'package:dartz/dartz.dart';
import '../models/model.dart';
import '../repository/repository.dart';
import 'BaseUsecase.dart';

class GetBarterHistoryUseCase extends BaseUsecase<List<BarterHistoryEntryM>, NoParams> {
  final Repository _repository;

  GetBarterHistoryUseCase(this._repository);

  @override
  Future<Either<Failture, List<BarterHistoryEntryM>>> execute(NoParams params) async {
    return _repository.getBarterHistory();
  }
}
