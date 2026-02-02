import 'package:dartz/dartz.dart';
import '../models/model.dart';
import '../repository/repository.dart';
import 'BaseUsecase.dart';

class GetDropItemsUseCase extends BaseUsecase<List<DropItemM>, NoParams> {
  final Repository _repository;

  GetDropItemsUseCase(this._repository);

  @override
  Future<Either<Failture, List<DropItemM>>> execute(NoParams params) async {
    return await _repository.getDropItems();
  }
}
