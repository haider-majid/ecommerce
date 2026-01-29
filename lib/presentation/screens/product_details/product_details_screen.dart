import 'package:ecommerce/presentation/providers/product_details_notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../../domain/entities/product.dart';
import 'widgets/product_details_add_to_cart_bar.dart';
import 'widgets/product_details_content_sliver.dart';
import 'widgets/product_details_sliver_app_bar.dart';

class ProductDetailsScreen extends ConsumerWidget {
  final int productId;

  const ProductDetailsScreen({super.key, required this.productId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(productDetailsProvider(productId));

    return Scaffold(
      backgroundColor: AppColors.white,

      body: _buildBody(context, ref, state),
    );
  }

  Widget _buildBody(
    BuildContext context,
    WidgetRef ref,
    ProductDetailsState state,
  ) {
    if (state.isLoading) return _loading();
    if (state.error != null) return _error(context, ref, state.error!);
    if (state.product == null) return const SizedBox.shrink();
    return _view(state.product!);
  }

  Widget _loading() => const Center(
    child: CircularProgressIndicator(color: AppColors.primaryPurple),
  );

  Widget _view(Product product) {
    return Stack(
      children: [
        CustomScrollView(
          slivers: [
            ProductDetailsSliverAppBar(product: product),
            ProductDetailsContentSliver(product: product),
          ],
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          child: ProductDetailsAddToCartBar(productTitle: product.title),
        ),
      ],
    );
  }

  Widget _error(BuildContext context, WidgetRef ref, String error) {
    return Center(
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
              'Failed to load product',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              error,
              style: Theme.of(context).textTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () => ref
                  .read(productDetailsProvider(productId).notifier)
                  .load(productId),
              icon: const Icon(Icons.refresh),
              label: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}
