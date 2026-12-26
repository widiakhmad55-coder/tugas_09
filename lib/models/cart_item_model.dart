class CartItemModel {
  new({
    required this.id,
    required this.image,
    required this.name,
    required this.price,
    required this.unit,
    required this.qty,
  });

  final String id;
  final String image;
  final String name;
  final double price;
  final String unit;
  double qty;

  double get total => price * qty;

  CartItemModel copyWith(double qty) {
    return CartItemModel(
      id: id,
      image: image,
      name: name,
      price: price,
      unit: unit,
      qty: qty,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'image': image,
      'name': name,
      'price': price,
      'unit': unit,
    };
  }

  CartItemModel fromMap(Map<String, dynamic> json) {
    return CartItemModel(
      id: json['id'],
      image: json['image'],
      name: json['name'],
      price: json['price'],
      unit: json['unit'],
      qty: json['qty'],
    );
  }
}
