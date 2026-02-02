part of 'cart_bloc.dart';

abstract class CartState extends Equatable {
  const CartState();

  @override
  List<Object> get props => [];
}

class CartInitial extends CartState {
  const CartInitial();
}

class CartLoading extends CartState {
  const CartLoading();
}

class CartLoaded extends CartState {
  final CartModel cart;

  const CartLoaded({required this.cart});

  @override
  List<Object> get props => [cart];
}

class CartItemAdded extends CartState {
  final CartItemModel cartItem;
  final CartModel updatedCart;

  const CartItemAdded({
    required this.cartItem,
    required this.updatedCart,
  });

  @override
  List<Object> get props => [cartItem, updatedCart];
}

class CartItemUpdated extends CartState {
  final CartItemModel cartItem;
  final CartModel updatedCart;

  const CartItemUpdated({
    required this.cartItem,
    required this.updatedCart,
  });

  @override
  List<Object> get props => [cartItem, updatedCart];
}

class CartItemRemoved extends CartState {
  final CartModel updatedCart;

  const CartItemRemoved({required this.updatedCart});

  @override
  List<Object> get props => [updatedCart];
}

class CartCleared extends CartState {
  const CartCleared();
}

class CartError extends CartState {
  final String message;

  const CartError({required this.message});

  @override
  List<Object> get props => [message];
}
