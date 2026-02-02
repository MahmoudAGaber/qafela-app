import 'package:dartz/dartz.dart';
import '../models/model.dart';
import '../repository/repository.dart';
import 'BaseUsecase.dart';

class GetDropPurchasesParams {
  final String dropId;

  const GetDropPurchasesParams({required this.dropId});
}

class GetDropPurchasesUseCase extends BaseUsecase<List<DropPurchaseEntryM>, GetDropPurchasesParams> {
  final Repository _repository;

  GetDropPurchasesUseCase(this._repository);

  @override
  Future<Either<Failture, List<DropPurchaseEntryM>>> execute(GetDropPurchasesParams params) async {
    return _repository.getDropPurchases(params.dropId);
  }
}
