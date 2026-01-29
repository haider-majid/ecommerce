import '../entities/product.dart';

abstract class ProductRepository {
  /// Get products with pagination
  Future<List<Product>> getProducts({int limit = 20, int skip = 0});

  /// Search products by query
  Future<List<Product>> searchProducts({
    required String query,
    int limit = 20,
    int skip = 0,
  });

  /// Get single product by ID
  Future<Product> getProductById(int id);

  /// Get total count of products
  Future<int> getTotalProductCount();
}
