import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class BrandChip extends StatelessWidget {
  final String brandName;
  final bool isSelected;
  final VoidCallback onTap;

  const BrandChip({
    super.key,
    required this.brandName,
    this.isSelected = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        margin: const EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primaryPurple : AppColors.background,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          brandName,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: isSelected ? AppColors.white : AppColors.primaryText,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
