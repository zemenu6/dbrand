import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../../data/datasources/cart_remote_datasource.dart';
import '../../data/models/cart_model.dart';
import '../../domain/repositories/cart_repository.dart';

class CartRepositoryImpl implements CartRepository {
  final CartRemoteDataSource remoteDataSource;
  
  CartRepositoryImpl({required this.remoteDataSource});
  
  @override
  Future<Either<Failure, CartModel>> getCart() async {
    try {
      final cart = await remoteDataSource.getCart();
      return Right(cart);
    } on Failure catch (failure) {
      return Left(failure);
    } catch (e) {
      return Left(ServerFailure('Unexpected error: $e'));
    }
  }
  
  @override
  Future<Either<Failure, CartItemModel>> addToCart({
    required String shoeId,
    required int size,
    required int quantity,
  }) async {
    try {
      final cartItemData = {
        'shoe_id': shoeId,
        'size': size,
        'quantity': quantity,
      };
      
      final cartItem = await remoteDataSource.addToCart(cartItemData);
      return Right(cartItem);
    } on Failure catch (failure) {
      return Left(failure);
    } catch (e) {
      return Left(ServerFailure('Unexpected error: $e'));
    }
  }
  
  @override
  Future<Either<Failure, CartItemModel>> updateCartItem({
    required String itemId,
    required int quantity,
  }) async {
    try {
      final cartItemData = {
        'quantity': quantity,
      };
      
      final cartItem = await remoteDataSource.updateCartItem(itemId, cartItemData);
      return Right(cartItem);
    } on Failure catch (failure) {
      return Left(failure);
    } catch (e) {
      return Left(ServerFailure('Unexpected error: $e'));
    }
  }
  
  @override
  Future<Either<Failure, void>> removeFromCart(String itemId) async {
    try {
      await remoteDataSource.removeFromCart(itemId);
      return const Right(null);
    } on Failure catch (failure) {
      return Left(failure);
    } catch (e) {
      return Left(ServerFailure('Unexpected error: $e'));
    }
  }
  
  @override
  Future<Either<Failure, void>> clearCart() async {
    try {
      await remoteDataSource.clearCart();
      return const Right(null);
    } on Failure catch (failure) {
      return Left(failure);
    } catch (e) {
      return Left(ServerFailure('Unexpected error: $e'));
    }
  }
}
