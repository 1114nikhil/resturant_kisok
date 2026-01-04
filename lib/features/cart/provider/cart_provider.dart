import 'package:flutter/foundation.dart';
import '../../products/model/product.dart';
import '../model/cart_item.dart';

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => List.unmodifiable(_items);

  // ---------- Cart Operations ----------

  void addProduct(Product product) {
    final index = _items.indexWhere(
      (item) => item.product.id == product.id,
    );

    if (index != -1) {
      _items[index].quantity++;
    } else {
      _items.add(CartItem(product: product));
    }
    notifyListeners();
  }

  void increment(Product product) {
    final item = _items.firstWhere(
      (e) => e.product.id == product.id,
    );
    item.quantity++;
    notifyListeners();
  }

  void decrement(Product product) {
    final item = _items.firstWhere(
      (e) => e.product.id == product.id,
    );

    if (item.quantity > 1) {
      item.quantity--;
    } else {
      _items.remove(item);
    }
    notifyListeners();
  }

  void remove(Product product) {
    _items.removeWhere(
      (item) => item.product.id == product.id,
    );
    notifyListeners();
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }

  // ---------- Calculations ----------

  double get subtotal {
    return _items.fold(
      0,
      (sum, item) =>
          sum + (item.product.price * item.quantity),
    );
  }

  double get gstTotal {
    return _items.fold(
      0,
      (sum, item) =>
          sum +
          (item.product.price *
              item.quantity *
              item.product.gst /
              100),
    );
  }

  double get total => subtotal + gstTotal;

  bool get isEmpty => _items.isEmpty;
}
