import 'package:dartz/dartz.dart';
import '../models/model.dart';
import '../repository/repository.dart';
import 'BaseUsecase.dart';

class GetBarterRecipesUseCase extends BaseUsecase<List<BarterRecipeM>, NoParams> {
  final Repository _repository;

  GetBarterRecipesUseCase(this._repository);

  @override
  Future<Either<Failture, List<BarterRecipeM>>> execute(NoParams params) async {
    return _repository.getBarterRecipes();
  }
}
