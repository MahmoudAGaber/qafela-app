import 'package:dartz/dartz.dart';
import '../repository/repository.dart';
import 'BaseUsecase.dart';

class UseBarterParams {
  final String key;

  const UseBarterParams({required this.key});
}

class UseBarterUseCase extends BaseUsecase<int, UseBarterParams> {
  final Repository _repository;

  UseBarterUseCase(this._repository);

  @override
  Future<Either<Failture, int>> execute(UseBarterParams params) async {
    return _repository.useBarter(params.key);
  }
}
