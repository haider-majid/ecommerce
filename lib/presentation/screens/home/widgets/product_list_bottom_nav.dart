import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class ProductListBottomNav extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const ProductListBottomNav({
    super.key,
    this.currentIndex = 0,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      backgroundColor: AppColors.white,
      selectedItemColor: AppColors.primaryPurple,
      unselectedItemColor: AppColors.secondaryText,
      selectedFontSize: 12,
      unselectedFontSize: 0,
      showUnselectedLabels: false,
      showSelectedLabels: true,
      currentIndex: currentIndex,
      elevation: 8,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home_outlined),
          activeIcon: SizedBox.shrink(),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.favorite_border),
          activeIcon: SizedBox.shrink(),
          label: 'Wishlist',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.shopping_bag_outlined),
          activeIcon: SizedBox.shrink(),
          label: 'Cart',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person_outline),
          activeIcon: SizedBox.shrink(),
          label: 'Profile',
        ),
      ],
      onTap: onTap,
    );
  }
}
