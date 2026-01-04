import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../provider/cart_provider.dart';
import '../../payment/ui/payment_screen.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Cart'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: cart.isEmpty
          ? const _EmptyCartView()
          : Column(
              children: const [
                Expanded(child: _CartItemList()),
                _CartSummary(),
                _CheckoutButton(),
              ],
            ),
    );
  }
}

////////////////////////////////
/// CART ITEM LIST
////////////////////////////////

class _CartItemList extends StatelessWidget {
  const _CartItemList();

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();

    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: cart.items.length,
      itemBuilder: (context, index) {
        final item = cart.items[index];

        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          elevation: 3,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                // PRODUCT IMAGE
                SizedBox(
                  width: 80,
                  height: 80,
                  child: Image.asset(
                    item.product.image,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 12),

                // PRODUCT DETAILS
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.product.name,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text('₹${item.product.price}'),
                      Text('GST: ${item.product.gst}%'),
                    ],
                  ),
                ),

                // QUANTITY CONTROLS
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.remove_circle_outline),
                      iconSize: 28,
                      onPressed: () =>
                          cart.decrement(item.product),
                    ),
                    Text(
                      item.quantity.toString(),
                      style: const TextStyle(fontSize: 18),
                    ),
                    IconButton(
                      icon: const Icon(Icons.add_circle_outline),
                      iconSize: 28,
                      onPressed: () =>
                          cart.increment(item.product),
                    ),
                  ],
                ),

                // DELETE BUTTON
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () =>
                      cart.remove(item.product),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

////////////////////////////////
/// CART SUMMARY
////////////////////////////////

class _CartSummary extends StatelessWidget {
  const _CartSummary();

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        border: const Border(
          top: BorderSide(color: Colors.grey),
        ),
      ),
      child: Column(
        children: [
          _SummaryRow(label: 'Subtotal', value: cart.subtotal),
          _SummaryRow(label: 'GST', value: cart.gstTotal),
          const Divider(),
          _SummaryRow(
            label: 'Total',
            value: cart.total,
            isBold: true,
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final double value;
  final bool isBold;

  const _SummaryRow({
    required this.label,
    required this.value,
    this.isBold = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 16,
              fontWeight:
                  isBold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          Text(
            '₹${value.toStringAsFixed(2)}',
            style: TextStyle(
              fontSize: 16,
              fontWeight:
                  isBold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}

////////////////////////////////
/// CHECKOUT BUTTON
////////////////////////////////

class _CheckoutButton extends StatelessWidget {
  const _CheckoutButton();

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();

    return Padding(
      padding: const EdgeInsets.all(16),
      child: SizedBox(
        width: double.infinity,
        height: 55,
        child: ElevatedButton(
          onPressed: cart.isEmpty
              ? null
              : () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          const PaymentScreen(),
                    ),
                  );
                },
          child: const Text(
            'Proceed to Payment',
            style: TextStyle(fontSize: 18),
          ),
        ),
      ),
    );
  }
}

////////////////////////////////
/// EMPTY CART VIEW
////////////////////////////////

class _EmptyCartView extends StatelessWidget {
  const _EmptyCartView();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'Your cart is empty',
        style: TextStyle(fontSize: 20),
      ),
    );
  }
}
