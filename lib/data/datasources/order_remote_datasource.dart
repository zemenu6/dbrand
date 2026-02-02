import 'package:dio/dio.dart';
import '../../../core/errors/failures.dart';
import '../../../core/network/api_client.dart';
import '../models/order_model.dart';

abstract class OrderRemoteDataSource {
  Future<OrderModel> createOrder(Map<String, dynamic> orderData);
  Future<List<OrderModel>> getUserOrders();
  Future<OrderModel> getOrderById(String id);
}

class OrderRemoteDataSourceImpl implements OrderRemoteDataSource {
  final ApiClient _apiClient;
  
  OrderRemoteDataSourceImpl(this._apiClient);
  
  @override
  Future<OrderModel> createOrder(Map<String, dynamic> orderData) async {
    try {
      final response = await _apiClient.dio.post(
        '/orders',
        data: orderData,
      );
      
      if (response.statusCode == 200) {
        return OrderModel.fromJson(response.data);
      } else {
        throw ServerFailure('Failed to create order');
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError ||
          e.type == DioExceptionType.connectionTimeout) {
        throw NetworkFailure('Network error: ${e.message}');
      } else if (e.response?.statusCode == 400) {
        throw ValidationFailure(e.response?.data['message'] ?? 'Order validation failed');
      } else {
        throw ServerFailure(e.response?.data['message'] ?? 'Failed to create order');
      }
    } catch (e) {
      throw ServerFailure('Unexpected error: $e');
    }
  }
  
  @override
  Future<List<OrderModel>> getUserOrders() async {
    try {
      final response = await _apiClient.dio.get('/orders/my');
      
      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data.map((json) => OrderModel.fromJson(json)).toList();
      } else {
        throw ServerFailure('Failed to load orders');
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError ||
          e.type == DioExceptionType.connectionTimeout) {
        throw NetworkFailure('Network error: ${e.message}');
      } else {
        throw ServerFailure(e.response?.data['message'] ?? 'Failed to load orders');
      }
    } catch (e) {
      throw ServerFailure('Unexpected error: $e');
    }
  }
  
  @override
  Future<OrderModel> getOrderById(String id) async {
    try {
      final response = await _apiClient.dio.get('/orders/$id');
      
      if (response.statusCode == 200) {
        return OrderModel.fromJson(response.data);
      } else {
        throw ServerFailure('Order not found');
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError ||
          e.type == DioExceptionType.connectionTimeout) {
        throw NetworkFailure('Network error: ${e.message}');
      } else if (e.response?.statusCode == 404) {
        throw ServerFailure('Order not found');
      } else {
        throw ServerFailure(e.response?.data['message'] ?? 'Failed to load order');
      }
    } catch (e) {
      throw ServerFailure('Unexpected error: $e');
    }
  }
}
