import 'package:flutter/material.dart';
import 'package:resturant_kisok/features/cart/ui/cart_screen.dart';

class UltHeader extends StatelessWidget {
  const UltHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      color: Colors.black,
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
          const Expanded(
            child: Center(
              child: Text(
                'Restaurant Kiosk',
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.shopping_cart, color: Colors.white),
            onPressed: () {Navigator.push(context,MaterialPageRoute(builder: (_) => const CartScreen()),);
},
          ),
        ],
      ),
    );
  }
}
