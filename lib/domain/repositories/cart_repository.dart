import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../../data/models/cart_model.dart';

abstract class CartRepository {
  Future<Either<Failure, CartModel>> getCart();
  Future<Either<Failure, CartItemModel>> addToCart({
    required String shoeId,
    required int size,
    required int quantity,
  });
  Future<Either<Failure, CartItemModel>> updateCartItem({
    required String itemId,
    required int quantity,
  });
  Future<Either<Failure, void>> removeFromCart(String itemId);
  Future<Either<Failure, void>> clearCart();
}
