import 'package:dio/dio.dart';
import '../../../core/errors/failures.dart';
import '../../../core/network/api_client.dart';
import '../models/shoe_model.dart';

abstract class ShoeRemoteDataSource {
  Future<List<ShoeModel>> getShoes({
    String? brand,
    int? minSize,
    int? maxSize,
    double? minPrice,
    double? maxPrice,
  });
  
  Future<ShoeModel> getShoeById(String id);
}

class ShoeRemoteDataSourceImpl implements ShoeRemoteDataSource {
  final ApiClient _apiClient;
  
  ShoeRemoteDataSourceImpl(this._apiClient);
  
  @override
  Future<List<ShoeModel>> getShoes({
    String? brand,
    int? minSize,
    int? maxSize,
    double? minPrice,
    double? maxPrice,
  }) async {
    try {
      final queryParams = <String, dynamic>{};
      
      if (brand != null) queryParams['brand'] = brand;
      if (minSize != null) queryParams['minSize'] = minSize;
      if (maxSize != null) queryParams['maxSize'] = maxSize;
      if (minPrice != null) queryParams['minPrice'] = minPrice;
      if (maxPrice != null) queryParams['maxPrice'] = maxPrice;
      
      final response = await _apiClient.dio.get(
        '/shoes',
        queryParameters: queryParams.isNotEmpty ? queryParams : null,
      );
      
      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data.map((json) => ShoeModel.fromJson(json)).toList();
      } else {
        throw ServerFailure('Failed to load shoes');
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError ||
          e.type == DioExceptionType.connectionTimeout) {
        throw NetworkFailure('Network error: ${e.message}');
      } else {
        throw ServerFailure(e.response?.data['message'] ?? 'Failed to load shoes');
      }
    } catch (e) {
      throw ServerFailure('Unexpected error: $e');
    }
  }
  
  @override
  Future<ShoeModel> getShoeById(String id) async {
    try {
      final response = await _apiClient.dio.get('/shoes/$id');
      
      if (response.statusCode == 200) {
        return ShoeModel.fromJson(response.data);
      } else {
        throw ServerFailure('Shoe not found');
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError ||
          e.type == DioExceptionType.connectionTimeout) {
        throw NetworkFailure('Network error: ${e.message}');
      } else if (e.response?.statusCode == 404) {
        throw ServerFailure('Shoe not found');
      } else {
        throw ServerFailure(e.response?.data['message'] ?? 'Failed to load shoe');
      }
    } catch (e) {
      throw ServerFailure('Unexpected error: $e');
    }
  }
}
