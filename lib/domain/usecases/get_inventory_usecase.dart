import 'package:dartz/dartz.dart';
import '../models/model.dart';
import '../repository/repository.dart';
import 'BaseUsecase.dart';

class GetInventoryUseCase extends BaseUsecase<List<InventoryItemM>, NoParams> {
  final Repository _repository;

  GetInventoryUseCase(this._repository);

  @override
  Future<Either<Failture, List<InventoryItemM>>> execute(NoParams params) async {
    return _repository.getInventory();
  }
}
