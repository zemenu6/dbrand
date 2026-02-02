import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../../data/datasources/order_remote_datasource.dart';
import '../../data/models/order_model.dart';
import '../../domain/repositories/order_repository.dart';

class OrderRepositoryImpl implements OrderRepository {
  final OrderRemoteDataSource remoteDataSource;
  
  OrderRepositoryImpl(this.remoteDataSource);
  
  @override
  Future<Either<Failure, OrderModel>> createOrder({
    required List<Map<String, dynamic>> items,
    required int deliveryDays,
  }) async {
    try {
      final orderData = {
        'items': items,
        'deliveryDays': deliveryDays,
      };
      
      final order = await remoteDataSource.createOrder(orderData);
      return Right(order);
    } on Failure catch (failure) {
      return Left(failure);
    } catch (e) {
      return Left(ServerFailure('Unexpected error: $e'));
    }
  }
  
  @override
  Future<Either<Failure, List<OrderModel>>> getUserOrders() async {
    try {
      final orders = await remoteDataSource.getUserOrders();
      return Right(orders);
    } on Failure catch (failure) {
      return Left(failure);
    } catch (e) {
      return Left(ServerFailure('Unexpected error: $e'));
    }
  }
  
  @override
  Future<Either<Failure, OrderModel>> getOrderById(String id) async {
    try {
      final order = await remoteDataSource.getOrderById(id);
      return Right(order);
    } on Failure catch (failure) {
      return Left(failure);
    } catch (e) {
      return Left(ServerFailure('Unexpected error: $e'));
    }
  }
}
