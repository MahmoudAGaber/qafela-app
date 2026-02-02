import 'package:dartz/dartz.dart';
import '../models/model.dart';
import '../repository/repository.dart';
import '../usecases/BaseUsecase.dart';
import '../../data/network/requests.dart';

class RegisterUseCase extends BaseUsecase<UserM, RegisterRequest> {
  final Repository _repository;

  RegisterUseCase(this._repository);

  @override
  Future<Either<Failture, UserM>> execute(RegisterRequest params) async {
    return await _repository.register(params);
  }
}

class LoginUseCase extends BaseUsecase<UserM, LoginRequest> {
  final Repository _repository;

  LoginUseCase(this._repository);

  @override
  Future<Either<Failture, UserM>> execute(LoginRequest params) async {
    return await _repository.login(params);
  }
}

