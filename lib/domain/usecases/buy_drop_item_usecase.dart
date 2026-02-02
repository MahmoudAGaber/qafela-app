import 'package:dartz/dartz.dart';
import '../models/model.dart';
import '../repository/repository.dart';
import 'BaseUsecase.dart';

class BuyDropItemParams {
  final String dropId;
  final String itemId;

  const BuyDropItemParams({
    required this.dropId,
    required this.itemId,
  });
}

class BuyDropItemUseCase extends BaseUsecase<DropPurchaseM, BuyDropItemParams> {
  final Repository _repository;

  BuyDropItemUseCase(this._repository);

  @override
  Future<Either<Failture, DropPurchaseM>> execute(BuyDropItemParams params) async {
    return _repository.purchaseDropItem(params.dropId, params.itemId);
  }
}
