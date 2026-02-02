import 'package:dio/dio.dart';
import '../../../core/errors/failures.dart';
import '../../../core/network/api_client.dart';
import '../models/cart_model.dart';

abstract class CartRemoteDataSource {
  Future<CartModel> getCart();
  Future<CartItemModel> addToCart(Map<String, dynamic> cartItemData);
  Future<CartItemModel> updateCartItem(String itemId, Map<String, dynamic> cartItemData);
  Future<void> removeFromCart(String itemId);
  Future<void> clearCart();
}

class CartRemoteDataSourceImpl implements CartRemoteDataSource {
  final ApiClient _apiClient;
  
  CartRemoteDataSourceImpl(this._apiClient);
  
  @override
  Future<CartModel> getCart() async {
    try {
      final response = await _apiClient.dio.get('/cart');
      
      if (response.statusCode == 200) {
        return CartModel.fromJson(response.data);
      } else {
        throw ServerFailure('Failed to load cart');
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError ||
          e.type == DioExceptionType.connectionTimeout) {
        throw NetworkFailure('Network error: ${e.message}');
      } else if (e.response?.statusCode == 404) {
        // Cart not found, return empty cart
        return CartModel(
          id: '',
          userId: '',
          items: [],
          totalPrice: 0.0,
          createdAt: DateTime.now().toIso8601String(),
          updatedAt: DateTime.now().toIso8601String(),
        );
      } else {
        throw ServerFailure(e.response?.data['message'] ?? 'Failed to load cart');
      }
    } catch (e) {
      throw ServerFailure('Unexpected error: $e');
    }
  }
  
  @override
  Future<CartItemModel> addToCart(Map<String, dynamic> cartItemData) async {
    try {
      final response = await _apiClient.dio.post(
        '/cart/items',
        data: cartItemData,
      );
      
      if (response.statusCode == 200 || response.statusCode == 201) {
        return CartItemModel.fromJson(response.data);
      } else {
        throw ServerFailure('Failed to add item to cart');
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError ||
          e.type == DioExceptionType.connectionTimeout) {
        throw NetworkFailure('Network error: ${e.message}');
      } else if (e.response?.statusCode == 400) {
        throw ValidationFailure(e.response?.data['message'] ?? 'Invalid cart item data');
      } else if (e.response?.statusCode == 409) {
        throw ValidationFailure('Item already in cart');
      } else {
        throw ServerFailure(e.response?.data['message'] ?? 'Failed to add item to cart');
      }
    } catch (e) {
      throw ServerFailure('Unexpected error: $e');
    }
  }
  
  @override
  Future<CartItemModel> updateCartItem(String itemId, Map<String, dynamic> cartItemData) async {
    try {
      final response = await _apiClient.dio.put(
        '/cart/items/$itemId',
        data: cartItemData,
      );
      
      if (response.statusCode == 200) {
        return CartItemModel.fromJson(response.data);
      } else {
        throw ServerFailure('Failed to update cart item');
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError ||
          e.type == DioExceptionType.connectionTimeout) {
        throw NetworkFailure('Network error: ${e.message}');
      } else if (e.response?.statusCode == 404) {
        throw ServerFailure('Cart item not found');
      } else {
        throw ServerFailure(e.response?.data['message'] ?? 'Failed to update cart item');
      }
    } catch (e) {
      throw ServerFailure('Unexpected error: $e');
    }
  }
  
  @override
  Future<void> removeFromCart(String itemId) async {
    try {
      final response = await _apiClient.dio.delete('/cart/items/$itemId');
      
      if (response.statusCode != 200 && response.statusCode != 204) {
        throw ServerFailure('Failed to remove item from cart');
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError ||
          e.type == DioExceptionType.connectionTimeout) {
        throw NetworkFailure('Network error: ${e.message}');
      } else if (e.response?.statusCode == 404) {
        throw ServerFailure('Cart item not found');
      } else {
        throw ServerFailure(e.response?.data['message'] ?? 'Failed to remove item from cart');
      }
    } catch (e) {
      throw ServerFailure('Unexpected error: $e');
    }
  }
  
  @override
  Future<void> clearCart() async {
    try {
      final response = await _apiClient.dio.delete('/cart');
      
      if (response.statusCode != 200 && response.statusCode != 204) {
        throw ServerFailure('Failed to clear cart');
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError ||
          e.type == DioExceptionType.connectionTimeout) {
        throw NetworkFailure('Network error: ${e.message}');
      } else {
        throw ServerFailure(e.response?.data['message'] ?? 'Failed to clear cart');
      }
    } catch (e) {
      throw ServerFailure('Unexpected error: $e');
    }
  }
}
