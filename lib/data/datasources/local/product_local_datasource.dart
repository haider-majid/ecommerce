import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/constants/api_constants.dart';
import '../../models/product_model.dart';

class ProductLocalDataSource {
  final SharedPreferences _prefs;

  ProductLocalDataSource(this._prefs);

  /// Cache products
  Future<void> cacheProducts(List<ProductModel> products) async {
    final jsonList = products.map((p) => p.toJson()).toList();
    final jsonString = jsonEncode(jsonList);

    await _prefs.setString(ApiConstants.cacheKey, jsonString);
    await _prefs.setInt(
      ApiConstants.cacheTimestampKey,
      DateTime.now().millisecondsSinceEpoch,
    );
  }

  /// Get cached products
  Future<List<ProductModel>?> getCachedProducts() async {
    final jsonString = _prefs.getString(ApiConstants.cacheKey);
    final timestamp = _prefs.getInt(ApiConstants.cacheTimestampKey);

    if (jsonString == null || timestamp == null) {
      return null;
    }

    // Check if cache is expired
    final cacheTime = DateTime.fromMillisecondsSinceEpoch(timestamp);
    final now = DateTime.now();
    final difference = now.difference(cacheTime);

    if (difference > ApiConstants.cacheExpiration) {
      // Cache expired
      await clearCache();
      return null;
    }

    try {
      final jsonList = jsonDecode(jsonString) as List;
      return jsonList
          .map((json) => ProductModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      // If there's an error parsing, clear the cache
      await clearCache();
      return null;
    }
  }

  /// Clear cache
  Future<void> clearCache() async {
    await _prefs.remove(ApiConstants.cacheKey);
    await _prefs.remove(ApiConstants.cacheTimestampKey);
  }

  /// Check if cache is valid
  Future<bool> isCacheValid() async {
    final timestamp = _prefs.getInt(ApiConstants.cacheTimestampKey);

    if (timestamp == null) {
      return false;
    }

    final cacheTime = DateTime.fromMillisecondsSinceEpoch(timestamp);
    final now = DateTime.now();
    final difference = now.difference(cacheTime);

    return difference <= ApiConstants.cacheExpiration;
  }
}
