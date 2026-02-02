import 'package:dartz/dartz.dart';
import '../models/model.dart';
import '../repository/repository.dart';
import 'BaseUsecase.dart';
import 'preview_barter_usecase.dart';

class ConfirmBarterUseCase extends BaseUsecase<BarterItemMetaM, BarterPairParams> {
  final Repository _repository;

  ConfirmBarterUseCase(this._repository);

  @override
  Future<Either<Failture, BarterItemMetaM>> execute(BarterPairParams params) async {
    return _repository.confirmBarter(params.item1Key, params.item2Key);
  }
}
