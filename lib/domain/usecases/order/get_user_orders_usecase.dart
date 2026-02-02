import 'package:dartz/dartz.dart';
import '../../../core/errors/failures.dart';
import '../../../core/usecases/usecase.dart';
import '../../../data/models/order_model.dart';
import '../../repositories/order_repository.dart';

class GetUserOrdersUseCase implements UseCase<List<OrderModel>, NoParams> {
  final OrderRepository repository;
  
  GetUserOrdersUseCase(this.repository);
  
  @override
  Future<Either<Failure, List<OrderModel>>> call(NoParams params) async {
    return await repository.getUserOrders();
  }
}
