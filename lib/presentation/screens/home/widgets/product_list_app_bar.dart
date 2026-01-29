import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class ProductListAppBar extends StatelessWidget implements PreferredSizeWidget {
  final bool isScrolled;

  const ProductListAppBar({super.key, required this.isScrolled});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: isScrolled ? AppColors.white : AppColors.background,
      elevation: isScrolled ? 2 : 0,
      leading: IconButton(
        icon: const Icon(Icons.menu, color: AppColors.primaryText),
        onPressed: () {},
      ),
      actions: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: IconButton(
            icon: const Icon(
              Icons.shopping_cart_outlined,
              color: AppColors.primaryText,
            ),
            onPressed: () {},
          ),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
