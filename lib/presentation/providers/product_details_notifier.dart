import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';
import '../providers/repository_providers.dart';

// STATE
class ProductDetailsState {
  final Product? product;
  final bool isLoading;
  final String? error;

  const ProductDetailsState({this.product, this.isLoading = false, this.error});

  ProductDetailsState copyWith({
    Product? product,
    bool? isLoading,
    String? error,
  }) {
    return ProductDetailsState(
      product: product ?? this.product,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

// NOTIFIER
class ProductDetailsNotifier extends StateNotifier<ProductDetailsState> {
  ProductDetailsNotifier(this._repo) : super(const ProductDetailsState());

  final ProductRepository _repo;

  Future<void> load(int id) async {
    state = const ProductDetailsState(isLoading: true);
    try {
      final product = await _repo.getProductById(id);
      state = ProductDetailsState(product: product);
    } catch (e) {
      state = ProductDetailsState(error: e.toString());
    }
  }
}

// PROVIDER
final productDetailsProvider =
    StateNotifierProvider.family<
      ProductDetailsNotifier,
      ProductDetailsState,
      int
    >((ref, id) {
      final notifier = ProductDetailsNotifier(
        ref.watch(productRepositoryProvider),
      );
      notifier.load(id);
      return notifier;
    });
