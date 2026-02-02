part of 'order_bloc.dart';

abstract class OrderEvent extends Equatable {
  const OrderEvent();

  @override
  List<Object> get props => [];
}

class LoadUserOrders extends OrderEvent {
  const LoadUserOrders();
}

class CreateOrder extends OrderEvent {
  final List<Map<String, dynamic>> items;
  final int deliveryDays;

  const CreateOrder({
    required this.items,
    required this.deliveryDays,
  });

  @override
  List<Object> get props => [items, deliveryDays];
}

class GetOrderById extends OrderEvent {
  final String orderId;

  const GetOrderById({required this.orderId});

  @override
  List<Object> get props => [orderId];
}
