import 'package:dartz/dartz.dart';
import '../../../core/errors/failures.dart';
import '../../../core/usecases/usecase.dart';
import '../../../data/models/order_model.dart';
import '../../repositories/order_repository.dart';

class CreateOrderUseCase implements UseCase<OrderModel, CreateOrderParams> {
  final OrderRepository repository;
  
  CreateOrderUseCase(this.repository);
  
  @override
  Future<Either<Failure, OrderModel>> call(CreateOrderParams params) async {
    return await repository.createOrder(
      items: params.items,
      deliveryDays: params.deliveryDays,
    );
  }
}

class CreateOrderParams {
  final List<Map<String, dynamic>> items;
  final int deliveryDays;
  
  const CreateOrderParams({
    required this.items,
    required this.deliveryDays,
  });
}
