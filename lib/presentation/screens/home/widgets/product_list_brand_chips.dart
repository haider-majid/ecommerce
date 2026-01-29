import 'package:flutter/material.dart';
import '../../../widgets/brand_chip.dart';

class ProductListBrandChips extends StatelessWidget {
  const ProductListBrandChips({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        children: [
          BrandChip(brandName: 'All', isSelected: true, onTap: () {}),
          BrandChip(brandName: 'Adidas', onTap: () {}),
          BrandChip(brandName: 'Nike', onTap: () {}),
          BrandChip(brandName: 'Fila', onTap: () {}),
          BrandChip(brandName: 'Puma', onTap: () {}),
        ],
      ),
    );
  }
}
