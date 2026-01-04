import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:resturant_kisok/features/products/provider/product_provider.dart';
import 'package:resturant_kisok/features/products/ui/product_card.dart';

class ProductGrid extends StatelessWidget {
  const ProductGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final products = context.watch<ProductProvider>().filteredProducts;

    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        childAspectRatio: 0.8,
      ),
      itemCount: products.length,
      itemBuilder: (_, i) => ProductCard(product: products[i]),
    );
  }
}
