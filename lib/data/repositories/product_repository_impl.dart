import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';
import '../datasources/local/product_local_datasource.dart';
import '../datasources/remote/product_remote_datasource.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDataSource _remoteDataSource;
  final ProductLocalDataSource _localDataSource;

  ProductRepositoryImpl({
    required ProductRemoteDataSource remoteDataSource,
    required ProductLocalDataSource localDataSource,
  }) : _remoteDataSource = remoteDataSource,
       _localDataSource = localDataSource;

  @override
  Future<List<Product>> getProducts({int limit = 20, int skip = 0}) async {
    try {
      // Try to get from cache first (only for first page)
      if (skip == 0) {
        final cachedProducts = await _localDataSource.getCachedProducts();
        if (cachedProducts != null && cachedProducts.isNotEmpty) {
          return cachedProducts.map((model) => model.toEntity()).toList();
        }
      }

      // Fetch from remote
      final response = await _remoteDataSource.getProducts(
        limit: limit,
        skip: skip,
      );

      // Cache the first page
      if (skip == 0) {
        await _localDataSource.cacheProducts(response.products);
      }

      return response.products.map((model) => model.toEntity()).toList();
    } catch (e) {
      // If remote fails and we have cache, return cache
      if (skip == 0) {
        final cachedProducts = await _localDataSource.getCachedProducts();
        if (cachedProducts != null && cachedProducts.isNotEmpty) {
          return cachedProducts.map((model) => model.toEntity()).toList();
        }
      }
      rethrow;
    }
  }

  @override
  Future<List<Product>> searchProducts({
    required String query,
    int limit = 20,
    int skip = 0,
  }) async {
    final response = await _remoteDataSource.searchProducts(
      query: query,
      limit: limit,
      skip: skip,
    );

    return response.products.map((model) => model.toEntity()).toList();
  }

  @override
  Future<Product> getProductById(int id) async {
    final productModel = await _remoteDataSource.getProductById(id);
    return productModel.toEntity();
  }

  @override
  Future<int> getTotalProductCount() async {
    final response = await _remoteDataSource.getProducts(limit: 1, skip: 0);
    return response.total;
  }
}
