import 'package:dartz/dartz.dart';
import '../../../core/errors/failures.dart';
import '../../../core/usecases/usecase.dart';
import '../../../data/models/shoe_model.dart';
import '../../repositories/shoe_repository.dart';

class GetShoeByIdUseCase implements UseCase<ShoeModel, String> {
  final ShoeRepository repository;
  
  GetShoeByIdUseCase(this.repository);
  
  @override
  Future<Either<Failure, ShoeModel>> call(String shoeId) async {
    return await repository.getShoeById(shoeId);
  }
}
