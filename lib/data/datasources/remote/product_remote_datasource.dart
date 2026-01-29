import 'package:dio/dio.dart';
import '../../../core/constants/api_constants.dart';
import '../../models/product_response_model.dart';
import '../../models/product_model.dart';

class ProductRemoteDataSource {
  final Dio _dio;

  ProductRemoteDataSource(this._dio);

  /// Get products with pagination
  Future<ProductResponseModel> getProducts({
    int limit = ApiConstants.defaultLimit,
    int skip = ApiConstants.defaultSkip,
  }) async {
    try {
      final response = await _dio.get(
        ApiConstants.products,
        queryParameters: {'limit': limit, 'skip': skip},
      );

      return ProductResponseModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  /// Search products by query
  Future<ProductResponseModel> searchProducts({
    required String query,
    int limit = ApiConstants.defaultLimit,
    int skip = ApiConstants.defaultSkip,
  }) async {
    try {
      final response = await _dio.get(
        ApiConstants.search,
        queryParameters: {'q': query, 'limit': limit, 'skip': skip},
      );

      return ProductResponseModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  /// Get single product by ID
  Future<ProductModel> getProductById(int id) async {
    try {
      final response = await _dio.get('${ApiConstants.products}/$id');
      return ProductModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Exception _handleError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return Exception(
          'Connection timeout. Please check your internet connection.',
        );
      case DioExceptionType.badResponse:
        return Exception('Server error: ${error.response?.statusCode}');
      case DioExceptionType.cancel:
        return Exception('Request cancelled');
      case DioExceptionType.connectionError:
        return Exception('No internet connection');
      default:
        return Exception('Something went wrong: ${error.message}');
    }
  }
}
