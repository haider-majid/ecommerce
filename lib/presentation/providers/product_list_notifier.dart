import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/constants/api_constants.dart';
import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';
import '../providers/repository_providers.dart';
import '../providers/ui_state_providers.dart';

// STATE

class ProductListState {
  final List<Product> items;
  final bool isLoading;
  final bool isLoadingMore;
  final bool hasMore;
  final int skip;
  final String? error;

  const ProductListState({
    this.items = const [],
    this.isLoading = false,
    this.isLoadingMore = false,
    this.hasMore = true,
    this.skip = 0,
    this.error,
  });

  ProductListState copyWith({
    List<Product>? items,
    bool? isLoading,
    bool? isLoadingMore,
    bool? hasMore,
    int? skip,
    String? error,
  }) {
    return ProductListState(
      items: items ?? this.items,
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      hasMore: hasMore ?? this.hasMore,
      skip: skip ?? this.skip,
      error: error,
    );
  }
}

/// NOTIFIER
class ProductListNotifier extends StateNotifier<ProductListState> {
  ProductListNotifier(this._repo, this._ref) : super(const ProductListState());

  final ProductRepository _repo;
  final Ref _ref;

  Future<void> load({bool refresh = false}) async {
    if (_shouldBlock(refresh)) return;

    final query = _ref.read(searchQueryProvider);
    final skip = refresh ? 0 : state.skip;

    _setLoading(refresh, skip);

    try {
      final items = await _fetch(query, skip);

      state = refresh ? _initialSuccess(items) : _paginationSuccess(items);
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        isLoadingMore: false,
        error: e.toString(),
      );
    }
  }

  void search(String query) {
    _ref.read(searchQueryProvider.notifier).state = query;
    load(refresh: true);
  }

  void clearSearch() {
    _ref.read(searchQueryProvider.notifier).state = '';
    load(refresh: true);
  }

  // Helpers (private)

  bool _shouldBlock(bool refresh) =>
      !refresh && (state.isLoading || state.isLoadingMore || !state.hasMore);

  void _setLoading(bool refresh, int skip) {
    if (refresh) {
      state = const ProductListState(isLoading: true);
    } else if (skip > 0) {
      state = state.copyWith(isLoadingMore: true);
    }
  }

  Future<List<Product>> _fetch(String query, int skip) {
    if (query.isEmpty) {
      return _repo.getProducts(limit: ApiConstants.defaultLimit, skip: skip);
    }

    return _repo.searchProducts(
      query: query,
      limit: ApiConstants.defaultLimit,
      skip: skip,
    );
  }

  ProductListState _initialSuccess(List<Product> items) {
    return ProductListState(
      items: items,
      hasMore: items.length >= ApiConstants.defaultLimit,
      skip: ApiConstants.defaultLimit,
    );
  }

  ProductListState _paginationSuccess(List<Product> items) {
    return state.copyWith(
      items: [...state.items, ...items],
      isLoadingMore: false,
      hasMore: items.length >= ApiConstants.defaultLimit,
      skip: state.skip + ApiConstants.defaultLimit,
    );
  }
}

// PROVIDER
final productListProvider =
    StateNotifierProvider<ProductListNotifier, ProductListState>((ref) {
      return ProductListNotifier(ref.watch(productRepositoryProvider), ref);
    });
