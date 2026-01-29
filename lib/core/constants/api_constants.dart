class ApiConstants {
  // Base URL
  static const String baseUrl = 'https://dummyjson.com';

  // Endpoints
  static const String products = '/products';
  static const String search = '/products/search';

  // Pagination
  static const int defaultLimit = 20;
  static const int defaultSkip = 0;

  // Cache
  static const String cacheKey = 'products_cache';
  static const String cacheTimestampKey = 'products_cache_timestamp';
  static const Duration cacheExpiration = Duration(hours: 1);
}
