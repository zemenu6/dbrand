import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../data/models/order_model.dart';
import '../../../domain/usecases/order/get_user_orders_usecase.dart';
import '../../../domain/usecases/order/create_order_usecase.dart';
import '../../../domain/usecases/order/get_order_by_id_usecase.dart';
import '../../../core/usecases/usecase.dart';

part 'order_event.dart';
part 'order_state.dart';

class OrderBloc extends Bloc<OrderEvent, OrderState> {
  final GetUserOrdersUseCase getUserOrdersUseCase;
  final CreateOrderUseCase createOrderUseCase;
  final GetOrderByIdUseCase getOrderByIdUseCase;
  
  OrderBloc({
    required this.getUserOrdersUseCase,
    required this.createOrderUseCase,
    required this.getOrderByIdUseCase,
  }) : super(OrderInitial()) {
    on<LoadUserOrders>(_onLoadUserOrders);
    on<CreateOrder>(_onCreateOrder);
    on<GetOrderById>(_onGetOrderById);
  }
  
  Future<void> _onLoadUserOrders(
    LoadUserOrders event,
    Emitter<OrderState> emit,
  ) async {
    emit(OrderLoading());
    
    final result = await getUserOrdersUseCase(NoParams());
    
    emit(result.fold(
      (failure) => OrderError(message: failure.message),
      (orders) => OrdersLoaded(orders: orders),
    ));
  }
  
  Future<void> _onCreateOrder(
    CreateOrder event,
    Emitter<OrderState> emit,
  ) async {
    emit(OrderLoading());
    
    final result = await createOrderUseCase(CreateOrderParams(
      items: event.items,
      deliveryDays: event.deliveryDays,
    ));
    
    emit(result.fold(
      (failure) => OrderError(message: failure.message),
      (order) => OrderCreated(order: order),
    ));
  }
  
  Future<void> _onGetOrderById(
    GetOrderById event,
    Emitter<OrderState> emit,
  ) async {
    emit(OrderLoading());
    
    final result = await getOrderByIdUseCase(GetOrderByIdParams(
      orderId: event.orderId,
    ));
    
    emit(result.fold(
      (failure) => OrderError(message: failure.message),
      (order) => OrderLoaded(order: order),
    ));
  }
}
