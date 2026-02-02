import 'package:dartz/dartz.dart';
import '../../../core/errors/failures.dart';
import '../../../core/usecases/usecase.dart';
import '../../../data/models/order_model.dart';
import '../../repositories/order_repository.dart';

class GetOrderByIdUseCase implements UseCase<OrderModel, GetOrderByIdParams> {
  final OrderRepository repository;
  
  GetOrderByIdUseCase(this.repository);
  
  @override
  Future<Either<Failure, OrderModel>> call(GetOrderByIdParams params) async {
    return await repository.getOrderById(params.orderId);
  }
}

class GetOrderByIdParams {
  final String orderId;
  
  const GetOrderByIdParams({
    required this.orderId,
  });
}
