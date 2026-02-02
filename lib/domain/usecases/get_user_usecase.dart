import 'package:dartz/dartz.dart';
import '../models/model.dart';
import '../repository/repository.dart';
import '../usecases/BaseUsecase.dart';

class GetUserUseCase extends BaseUsecase<UserM, NoParams> {
  final Repository _repository;

  GetUserUseCase(this._repository);

  @override
  Future<Either<Failture, UserM>> execute(NoParams params) async {
    return await _repository.getUser();
  }
}



