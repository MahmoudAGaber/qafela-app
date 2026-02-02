import 'package:dartz/dartz.dart';
import '../models/model.dart';

abstract class BaseUsecase<Type, Params> {
  Future<Either<Failture, Type>> execute(Params params);
}

class NoParams {
  const NoParams();
}

// Failure class for error handling
class Failture {
  final int code;
  final String message;

  const Failture(this.code, this.message);
}

