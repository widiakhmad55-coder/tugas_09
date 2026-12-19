import 'package:sesi05/models/cart_item_model.dart';

class ProductItem {
  new({
    required this.id,
    required this.imageAsset,
    required this.name,
    required this.price,
    required this.unit,
    //this.qty = 0,
  });

  final String id;
  final String imageAsset;
  final String name;
  final double price;
  final String unit;
  //double qty;

  CartItemModel toCart() {
    return CartItemModel(
      id: id,
      image: imageAsset,
      name: name,
      price: price,
      unit: unit,
      qty: 1,
    );
  }
}
