import 'package:flutter/material.dart';

import 'package:sesi05/models/cart_item_model.dart';

class CartProvider with ChangeNotifier {
  final List<CartItemModel> _items = [];

  List<CartItemModel> get items => _items;

  // Mengambil qty produk tertentu
  double getQuantity(String productID) {
    final index = _items.indexWhere((item) => item.id == productID);
    if (index != -1) {
      return _items[index].qty;
    }
    return 0;
  }

  // Dipanggil saat tombol 'Tambah' pertama kali di klik
  void addToCart(CartItemModel product) {
    final index = _items.indexWhere((item) => item.id == product.id);

    if (index != -1) {
      _items[index] = _items[index].copyWith(_items[index].qty + 1);
    } else {
      _items.add(product);
    }

    notifyListeners();
  }

  //Dipanggil saat tombol '+' diklik berdasarkan id
  void incrementProduct(String id) {
    final index = _items.indexWhere((item) => item.id == id);

    if (index != -1) {
      _items[index] = _items[index].copyWith(_items[index].qty + 1);
      notifyListeners();
    }
  }

  //Dipanggil saat tombol '-' diklik berdasarkan id
  void decrementProduct(String id) {
    final index = _items.indexWhere((item) => item.id == id);

    if (index != -1) {
      if (_items[index].qty > 1) {
        _items[index] = _items[index].copyWith(_items[index].qty - 1);
      } else {
        _items.removeAt(index);
      }
      notifyListeners();
    }
  }

  // Menghapus 1 jenis produk langsung dari keranjang
  void removeFromCart(String id) {
    _items.removeWhere((item) => item.id == id);
    notifyListeners();
  }

  // Menggunakan getter 'total' yang sudah ada di CartItemModel
  double get totalPrice => _items.fold(0, (sum, item) => sum + item.total);
}
