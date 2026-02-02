import 'package:dartz/dartz.dart';
import '../models/model.dart';
import '../repository/repository.dart';
import 'BaseUsecase.dart';

class GetQafalaUseCase extends BaseUsecase<QafalaM, NoParams> {
  final Repository _repository;

  GetQafalaUseCase(this._repository);

  @override
  Future<Either<Failture, QafalaM>> execute(NoParams params) async {
    return await _repository.getCurrentQafala();
  }
}

