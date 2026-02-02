import 'package:dartz/dartz.dart';
import '../../../core/errors/failures.dart';
import '../../../core/usecases/usecase.dart';
import '../../../data/models/cart_model.dart';
import '../../repositories/cart_repository.dart';

class UpdateCartItemUseCase implements UseCase<CartItemModel, UpdateCartItemParams> {
  final CartRepository repository;
  
  UpdateCartItemUseCase(this.repository);
  
  @override
  Future<Either<Failure, CartItemModel>> call(UpdateCartItemParams params) async {
    return await repository.updateCartItem(
      itemId: params.itemId,
      quantity: params.quantity,
    );
  }
}

class UpdateCartItemParams {
  final String itemId;
  final int quantity;
  
  const UpdateCartItemParams({
    required this.itemId,
    required this.quantity,
  });
}
