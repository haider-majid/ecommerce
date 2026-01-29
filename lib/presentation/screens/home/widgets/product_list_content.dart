import 'package:ecommerce/presentation/providers/product_list_notifier.dart';
import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../widgets/product_card.dart';
import '../../../widgets/product_skeleton.dart';
import '../../product_details/product_details_screen.dart';

class ProductListContent extends StatelessWidget {
  final ProductListState state;
  final ScrollController scrollController;
  final Future<void> Function() onRefresh;
  final VoidCallback onRetry;

  const ProductListContent({
    super.key,
    required this.state,
    required this.scrollController,
    required this.onRefresh,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    // Error (only if no cached items)
    if (state.error != null && state.items.isEmpty) {
      return _error(context);
    }

    // Loading OR Empty → Skeleton
    if (state.items.isEmpty) {
      return _skeletonGrid();
    }

    // Products Grid
    return RefreshIndicator(
      onRefresh: onRefresh,
      color: AppColors.primaryPurple,
      child: GridView.builder(
        controller: scrollController,
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.65,
          crossAxisSpacing: 15,
          mainAxisSpacing: 15,
        ),
        itemCount: state.items.length + (state.isLoadingMore ? 2 : 0),
        itemBuilder: (context, index) {
          if (index >= state.items.length) {
            return const ProductSkeleton();
          }

          final product = state.items[index];
          return ProductCard(
            product: product,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ProductDetailsScreen(productId: product.id),
                ),
              );
            },
          );
        },
      ),
    );
  }

  // Widgets

  Widget _skeletonGrid() => GridView.builder(
    padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2,
      childAspectRatio: 0.65,
      crossAxisSpacing: 15,
      mainAxisSpacing: 15,
    ),
    itemCount: 6,
    itemBuilder: (_, __) => const ProductSkeleton(),
  );

  Widget _error(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline,
            size: 64,
            color: AppColors.error.withValues(alpha: 0.5),
          ),
          const SizedBox(height: 16),
          Text(
            'Oops! Something went wrong',
            style: Theme.of(context).textTheme.titleLarge,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            state.error!,
            style: Theme.of(context).textTheme.bodySmall,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: onRetry,
            icon: const Icon(Icons.refresh),
            label: const Text('Retry'),
          ),
        ],
      ),
    ),
  );
}
