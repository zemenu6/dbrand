import 'package:dartz/dartz.dart';
import '../../../core/errors/failures.dart';
import '../../../core/usecases/usecase.dart';
import '../../../data/models/cart_model.dart';
import '../../repositories/cart_repository.dart';

class GetCartUseCase implements UseCase<CartModel, NoParams> {
  final CartRepository repository;
  
  GetCartUseCase(this.repository);
  
  @override
  Future<Either<Failure, CartModel>> call(NoParams params) async {
    return await repository.getCart();
  }
}
