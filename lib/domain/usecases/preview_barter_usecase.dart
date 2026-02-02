import 'package:dartz/dartz.dart';
import '../models/model.dart';
import '../repository/repository.dart';
import 'BaseUsecase.dart';

class BarterPairParams {
  final String item1Key;
  final String item2Key;

  const BarterPairParams({
    required this.item1Key,
    required this.item2Key,
  });
}

class PreviewBarterUseCase extends BaseUsecase<BarterItemMetaM, BarterPairParams> {
  final Repository _repository;

  PreviewBarterUseCase(this._repository);

  @override
  Future<Either<Failture, BarterItemMetaM>> execute(BarterPairParams params) async {
    return _repository.previewBarter(params.item1Key, params.item2Key);
  }
}
