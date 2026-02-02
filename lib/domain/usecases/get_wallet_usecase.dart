import 'package:dartz/dartz.dart';
import '../models/model.dart';
import '../repository/repository.dart';
import 'BaseUsecase.dart';

class GetWalletUseCase extends BaseUsecase<WalletM, NoParams> {
  final Repository _repository;

  GetWalletUseCase(this._repository);

  @override
  Future<Either<Failture, WalletM>> execute(NoParams params) async {
    return await _repository.getWallet();
  }
}

class AddBalanceUseCase extends BaseUsecase<WalletM, AddBalanceRequest> {
  final Repository _repository;

  AddBalanceUseCase(this._repository);

  @override
  Future<Either<Failture, WalletM>> execute(AddBalanceRequest request) async {
    return await _repository.addBalance(request.amount, request.note);
  }
}

class DeductBalanceUseCase extends BaseUsecase<WalletM, DeductBalanceRequest> {
  final Repository _repository;

  DeductBalanceUseCase(this._repository);

  @override
  Future<Either<Failture, WalletM>> execute(DeductBalanceRequest request) async {
    return await _repository.deductBalance(request.amount, request.note);
  }
}

class AddPointsUseCase extends BaseUsecase<WalletM, AddPointsRequest> {
  final Repository _repository;

  AddPointsUseCase(this._repository);

  @override
  Future<Either<Failture, WalletM>> execute(AddPointsRequest request) async {
    return await _repository.addPoints(request.points);
  }
}

class DeductPointsUseCase extends BaseUsecase<WalletM, DeductPointsRequest> {
  final Repository _repository;

  DeductPointsUseCase(this._repository);

  @override
  Future<Either<Failture, WalletM>> execute(DeductPointsRequest request) async {
    return await _repository.deductPoints(request.points);
  }
}

// Request classes
class AddBalanceRequest {
  final double amount;
  final String note;

  const AddBalanceRequest({
    required this.amount,
    required this.note,
  });
}

class DeductBalanceRequest {
  final double amount;
  final String note;

  const DeductBalanceRequest({
    required this.amount,
    required this.note,
  });
}

class AddPointsRequest {
  final double points;

  const AddPointsRequest({
    required this.points,
  });
}

class DeductPointsRequest {
  final double points;

  const DeductPointsRequest({
    required this.points,
  });
}
