import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../../data/models/order_model.dart';

abstract class OrderRepository {
  Future<Either<Failure, OrderModel>> createOrder({
    required List<Map<String, dynamic>> items,
    required int deliveryDays,
  });
  
  Future<Either<Failure, List<OrderModel>>> getUserOrders();
  Future<Either<Failure, OrderModel>> getOrderById(String id);
}
