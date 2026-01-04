import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../cart/provider/cart_provider.dart';

class PaymentScreen extends StatelessWidget {
  const PaymentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Payment')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              'Total Amount: ₹${cart.total.toStringAsFixed(2)}',
              style: const TextStyle(fontSize: 22),
            ),
            const SizedBox(height: 20),
            _PaymentButton(label: 'Cash'),
            _PaymentButton(label: 'Card'),
            _PaymentButton(label: 'UPI / QR'),
          ],
        ),
      ),
    );
  }
}

class _PaymentButton extends StatelessWidget {
  final String label;
  const _PaymentButton({required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: ElevatedButton(
        onPressed: () {
          // integrate printer + payment later
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('$label payment selected')),
          );
        },
        child: Text(label),
      ),
    );
  }
}
