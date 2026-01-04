import 'package:flutter/material.dart';
import 'package:resturant_kisok/features/products/model/product.dart';

class ProductProvider extends ChangeNotifier {
  String _selectedCategory = 'Shirt';

  String get selectedCategory => _selectedCategory;

  final List<Product> _allProducts = [
    Product(
      id: '1',
      name: 'Formal Shirt',
      category: 'Shirt',
      price: 500,
      gst: 12,
      image: 'assets/shirt.png',
    ),
    Product(
      id: '2',
      name: 'Denim Jacket',
      category: 'Jacket',
      price: 1500,
      gst: 18,
      image: 'assets/jacket.png',
    ),
  ];

  List<Product> get filteredProducts =>
      _allProducts.where((p) => p.category == _selectedCategory).toList();

  void selectCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }
}
