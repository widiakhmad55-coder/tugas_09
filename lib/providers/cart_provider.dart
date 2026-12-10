import 'package:flutter/material.dart';
import 'package:sesi05/components/product.dart';

class CartProvider with ChangeNotifier {
  final List<Product> _items = [];

  List<Product> get items => _items;

  // Menghitung Jumlah Quantity untuk produk tertentu berdasarkan id
  int getQuantity(String productID) {
    return _items.where((item) => item.id == productID).length;
  }

  void addToCart(Product product) {
    _items.add(product);
    notifyListeners();
  }

  void removeFromCart(Product product) {
    _items.remove(product);
    notifyListeners();
  }

  double get totalPrice => _items.fold(0, (sum, item) => sum + item.price);
}
