part of 'cart_bloc.dart';

abstract class CartEvent extends Equatable {
  const CartEvent();

  @override
  List<Object> get props => [];
}

class LoadCart extends CartEvent {
  const LoadCart();
}

class AddToCart extends CartEvent {
  final String shoeId;
  final int size;
  final int quantity;

  const AddToCart({
    required this.shoeId,
    required this.size,
    required this.quantity,
  });

  @override
  List<Object> get props => [shoeId, size, quantity];
}

class UpdateCartItem extends CartEvent {
  final String itemId;
  final int quantity;

  const UpdateCartItem({
    required this.itemId,
    required this.quantity,
  });

  @override
  List<Object> get props => [itemId, quantity];
}

class RemoveFromCart extends CartEvent {
  final String itemId;

  const RemoveFromCart({required this.itemId});

  @override
  List<Object> get props => [itemId];
}

class ClearCart extends CartEvent {
  const ClearCart();
}
