import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../data/models/cart_model.dart';
import '../../../domain/usecases/cart/get_cart_usecase.dart';
import '../../../domain/usecases/cart/add_to_cart_usecase.dart';
import '../../../domain/usecases/cart/update_cart_item_usecase.dart';
import '../../../domain/usecases/cart/remove_from_cart_usecase.dart';
import '../../../core/usecases/usecase.dart';

part 'cart_event.dart';
part 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  final GetCartUseCase getCartUseCase;
  final AddToCartUseCase addToCartUseCase;
  final UpdateCartItemUseCase updateCartItemUseCase;
  final RemoveFromCartUseCase removeFromCartUseCase;
  
  CartBloc({
    required this.getCartUseCase,
    required this.addToCartUseCase,
    required this.updateCartItemUseCase,
    required this.removeFromCartUseCase,
  }) : super(CartInitial()) {
    on<LoadCart>(_onLoadCart);
    on<AddToCart>(_onAddToCart);
    on<UpdateCartItem>(_onUpdateCartItem);
    on<RemoveFromCart>(_onRemoveFromCart);
    on<ClearCart>(_onClearCart);
  }
  
  Future<void> _onLoadCart(
    LoadCart event,
    Emitter<CartState> emit,
  ) async {
    emit(CartLoading());
    
    final result = await getCartUseCase(NoParams());
    
    emit(result.fold(
      (failure) => CartError(message: failure.message),
      (cart) => CartLoaded(cart: cart),
    ));
  }
  
  Future<void> _onAddToCart(
    AddToCart event,
    Emitter<CartState> emit,
  ) async {
    final currentState = state;
    if (currentState is CartLoaded) {
      emit(CartLoading());
      
      final result = await addToCartUseCase(AddToCartParams(
        shoeId: event.shoeId,
        size: event.size,
        quantity: event.quantity,
      ));
      
      result.fold(
        (failure) => emit(CartError(message: failure.message)),
        (cartItem) async {
          // Reload cart to get updated state
          final cartResult = await getCartUseCase(NoParams());
          cartResult.fold(
            (failure) => emit(CartError(message: failure.message)),
            (updatedCart) => emit(CartItemAdded(
              cartItem: cartItem,
              updatedCart: updatedCart,
            )),
          );
        },
      );
    }
  }
  
  Future<void> _onUpdateCartItem(
    UpdateCartItem event,
    Emitter<CartState> emit,
  ) async {
    final currentState = state;
    if (currentState is CartLoaded) {
      emit(CartLoading());
      
      final result = await updateCartItemUseCase(UpdateCartItemParams(
        itemId: event.itemId,
        quantity: event.quantity,
      ));
      
      result.fold(
        (failure) => emit(CartError(message: failure.message)),
        (cartItem) async {
          // Reload cart to get updated state
          final cartResult = await getCartUseCase(NoParams());
          cartResult.fold(
            (failure) => emit(CartError(message: failure.message)),
            (updatedCart) => emit(CartItemUpdated(
              cartItem: cartItem,
              updatedCart: updatedCart,
            )),
          );
        },
      );
    }
  }
  
  Future<void> _onRemoveFromCart(
    RemoveFromCart event,
    Emitter<CartState> emit,
  ) async {
    final currentState = state;
    if (currentState is CartLoaded) {
      emit(CartLoading());
      
      final result = await removeFromCartUseCase(RemoveFromCartParams(
        itemId: event.itemId,
      ));
      
      result.fold(
        (failure) => emit(CartError(message: failure.message)),
        (_) async {
          // Reload cart to get updated state
          final cartResult = await getCartUseCase(NoParams());
          cartResult.fold(
            (failure) => emit(CartError(message: failure.message)),
            (updatedCart) => emit(CartItemRemoved(updatedCart: updatedCart)),
          );
        },
      );
    }
  }
  
  Future<void> _onClearCart(
    ClearCart event,
    Emitter<CartState> emit,
  ) async {
    // This would need a clear cart use case implementation
    // For now, just emit cleared state
    emit(const CartCleared());
  }
}
