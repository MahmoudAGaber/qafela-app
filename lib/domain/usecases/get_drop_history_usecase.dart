import 'package:dartz/dartz.dart';
import '../models/model.dart';
import '../repository/repository.dart';
import 'BaseUsecase.dart';

class GetDropHistoryUseCase extends BaseUsecase<List<DropHistoryEntryM>, NoParams> {
  final Repository _repository;

  GetDropHistoryUseCase(this._repository);

  @override
  Future<Either<Failture, List<DropHistoryEntryM>>> execute(NoParams params) async {
    return _repository.getDropHistory();
  }
}
