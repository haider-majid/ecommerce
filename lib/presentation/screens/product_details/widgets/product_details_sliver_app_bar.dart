import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../domain/entities/product.dart';

class ProductDetailsSliverAppBar extends StatelessWidget {
  final Product product;
  final VoidCallback? onFavorite;

  const ProductDetailsSliverAppBar({
    super.key,
    required this.product,
    this.onFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      elevation: 0,
      surfaceTintColor: Colors.transparent,
      expandedHeight: 400,
      pinned: true,
      backgroundColor: AppColors.white,
      leading: Padding(
        padding: const EdgeInsets.all(8),
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.white,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: IconButton(
            icon: const Icon(Icons.arrow_back, color: AppColors.primaryText),
            onPressed: () => Navigator.pop(context),
          ),
        ),
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.all(8),
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.1),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: IconButton(
              icon: const Icon(
                Icons.favorite_border,
                color: AppColors.primaryText,
              ),
              onPressed: onFavorite ?? () {},
            ),
          ),
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        background: CachedNetworkImage(
          imageUrl: product.images.isNotEmpty
              ? product.images[0]
              : product.thumbnail,
          fit: BoxFit.cover,
          placeholder: (context, url) => Container(
            color: AppColors.background,
            child: const Center(
              child: CircularProgressIndicator(color: AppColors.primaryPurple),
            ),
          ),
          errorWidget: (context, url, error) => Container(
            color: AppColors.background,
            child: const Icon(
              Icons.image_not_supported_outlined,
              size: 64,
              color: AppColors.secondaryText,
            ),
          ),
        ),
      ),
    );
  }
}
