import 'package:dartz/dartz.dart';
import '../../../core/errors/failures.dart';
import '../../../core/usecases/usecase.dart';
import '../../../data/models/cart_model.dart';
import '../../repositories/cart_repository.dart';

class AddToCartUseCase implements UseCase<CartItemModel, AddToCartParams> {
  final CartRepository repository;
  
  AddToCartUseCase(this.repository);
  
  @override
  Future<Either<Failure, CartItemModel>> call(AddToCartParams params) async {
    return await repository.addToCart(
      shoeId: params.shoeId,
      size: params.size,
      quantity: params.quantity,
    );
  }
}

class AddToCartParams {
  final String shoeId;
  final int size;
  final int quantity;
  
  const AddToCartParams({
    required this.shoeId,
    required this.size,
    required this.quantity,
  });
}
