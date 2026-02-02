import 'package:dartz/dartz.dart';
import '../models/model.dart';
import '../repository/repository.dart';
import 'BaseUsecase.dart';

class ParticipateDropParams {
  final String itemId;

  const ParticipateDropParams({required this.itemId});
}

class ParticipateDropUseCase extends BaseUsecase<DropSessionM, ParticipateDropParams> {
  final Repository _repository;

  ParticipateDropUseCase(this._repository);

  @override
  Future<Either<Failture, DropSessionM>> execute(ParticipateDropParams params) async {
    return _repository.participateInDrop(params.itemId);
  }
}
