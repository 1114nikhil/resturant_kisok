import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:resturant_kisok/features/cart/provider/cart_provider.dart';
import 'package:resturant_kisok/features/products/model/product.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final cart = context.read<CartProvider>();

    return Card(
      child: Column(
        children: [
          Expanded(child: Image.asset(product.image)),
          Text(product.name),
          Text('₹${product.price}'),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(onPressed: () {}, icon: const Icon(Icons.remove)),
              const Text('1'),
              IconButton(onPressed: () {}, icon: const Icon(Icons.add)),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.delete, color: Colors.red),
              ),
            ],
          ),
          ElevatedButton(
            onPressed: () => cart.addProduct(product),
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }
}
