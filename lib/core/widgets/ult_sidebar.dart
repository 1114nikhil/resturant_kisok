import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:resturant_kisok/features/products/provider/product_provider.dart';

class UltSidebar extends StatelessWidget {
  const UltSidebar({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProductProvider>();

    final categories = ['Shirt', 'Pant', 'Jacket'];

    return Container(
      width: 180,
      color: Colors.grey.shade200,
      child: ListView(
        children: categories.map((cat) {
          return ListTile(
            title: Text(cat),
            selected: provider.selectedCategory == cat,
            onTap: () => provider.selectCategory(cat),
          );
        }).toList(),
      ),
    );
  }
}
