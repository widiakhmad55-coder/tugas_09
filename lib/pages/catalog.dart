import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sesi05/colors.dart';
import 'package:sesi05/components/product.dart';
import 'package:sesi05/components/regular_text.dart';
import 'package:sesi05/components/subtitle_text.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:intl/intl.dart';
import 'package:sesi05/extentions/currency_extensions.dart';
import 'package:sesi05/pages/checkout.dart';
import 'package:sesi05/providers/cart_provider.dart';

class CashierPage extends StatefulWidget {
  const CashierPage({super.key});

  @override
  State<CashierPage> createState() => _CashierPageState();
}

class _CashierPageState extends State<CashierPage> {
  final searchController = TextEditingController();

  final List<ProductItem> products = [
    ProductItem(
      id: 'PRD-001',
      imageAsset: 'assets/images/organic_potato.png',
      name: 'Organic Potato',
      price: 21000,
      unit: 'Kg',
    ),
    ProductItem(
      id: 'PRD-002',
      imageAsset: 'assets/images/fresh_carrot.png',
      name: 'Fresh Carrot',
      price: 15000,
      unit: 'Kg',
    ),
    ProductItem(
      id: 'PRD-003',
      imageAsset: 'assets/images/red_tomato.png',
      name: 'Red Tomato',
      price: 12000,
      unit: 'Kg',
    ),
    ProductItem(
      id: 'PRD-004',
      imageAsset: 'assets/images/green_brocolli.png',
      name: 'Green Brocolli',
      price: 25000,
      unit: 'Pcs',
    ),
  ];

  // int get totalItems {
  //   return quantities.values.fold(0, (sum, qty) => sum + qty);
  // }

  // double get totalPrice {
  //   double total = 0;
  //   quantities.forEach((productId, qty) {
  //     if (qty > 0) {
  //       final product = products.firstWhere((p) => p.id == productId);
  //       total += product.price * qty;
  //     }
  //   });
  //   return total;
  // }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    //Mendengarkan perubahan data dari CartProvider
    final cart = context.watch<CartProvider>();
    return Scaffold(
      appBar: AppBar(title: Text('Kasir')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: TextFormField(
              controller: searchController,
              decoration: InputDecoration(
                hintText: 'Search by product name or SKU',
                prefixIcon: Icon(Icons.search, size: 22),
              ),
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              itemCount: products.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 3 / 4,
              ),
              itemBuilder: (context, index) {
                final product = products[index];
                final qty = cart.getQuantity(product.id);

                return Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: 12,
                    children: [
                      Expanded(
                        child: Container(
                          width: double.infinity,

                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey),
                            borderRadius: BorderRadius.circular(10),
                          ),

                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.asset(
                              product.imageAsset,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                      RegularText.semiBold(text: product.name),
                      SubtitleText(
                        text: '${product.price.currency}/${product.unit}',
                      ),

                      qty > 0
                          ? Container(
                              height: 36,
                              decoration: BoxDecoration(
                                color: Colors.grey.shade100,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  SizedBox(
                                    width: 36,
                                    height: 36,
                                    child: OutlinedButton(
                                      onPressed: () {
                                        // setState(() {
                                        //   quantities[product.id] = qty - 1;
                                        // });

                                        context
                                            .read<CartProvider>()
                                            .decrementProduct(product.id);

                                        // ScaffoldMessenger.of(
                                        //   context,
                                        // ).showSnackBar(
                                        //   SnackBar(
                                        //     content: Text(
                                        //       '${product.name} telah dihapus dari keranjang',
                                        //     ),
                                        //   ),
                                        // );
                                      },
                                      style: OutlinedButton.styleFrom(
                                        padding: EdgeInsets.zero,
                                        backgroundColor: Colors.white,
                                        side: BorderSide(
                                          color: AppColors.primary,
                                        ),
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadiusGeometry.circular(8),
                                        ),
                                      ),
                                      child: Icon(
                                        Icons.remove,
                                        size: 18,
                                        color: AppColors.primary,
                                      ),
                                    ),
                                  ),
                                  RegularText.semiBold(text: '${qty.toInt()}'),
                                  SizedBox(
                                    width: 36,
                                    height: 36,
                                    child: OutlinedButton(
                                      onPressed: () {
                                        // setState(() {
                                        //   quantities[product.id] = qty + 1;
                                        // });

                                        context
                                            .read<CartProvider>()
                                            .incrementProduct(product.id);
                                        // ScaffoldMessenger.of(
                                        //   context,
                                        // ).showSnackBar(
                                        //   SnackBar(
                                        //     content: Text(
                                        //       '${product.name} masuk keranjang',
                                        //     ),
                                        //   ),
                                        // );
                                      },
                                      style: OutlinedButton.styleFrom(
                                        padding: EdgeInsets.zero,
                                        backgroundColor: Colors.white,
                                        side: BorderSide(
                                          color: AppColors.primary,
                                        ),
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadiusGeometry.circular(8),
                                        ),
                                      ),
                                      child: Icon(
                                        Icons.add,
                                        size: 18,
                                        color: AppColors.primary,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            )
                          : SizedBox(
                              height: 36,
                              child: ElevatedButton(
                                onPressed: () {
                                  // setState(() {
                                  //   quantities[product.id] = 1;
                                  // });

                                  //Panggil Provider s aat pertama kali tombol 'Tambah' di klik
                                  context.read<CartProvider>().addToCart(
                                    product.toCart(),
                                  );

                                  // ScaffoldMessenger.of(context).showSnackBar(
                                  //   SnackBar(
                                  //     content: Text(
                                  //       '${product.name} masuk keranjang',
                                  //     ),
                                  //   ),
                                  // );
                                },
                                style: ElevatedButton.styleFrom(
                                  padding: EdgeInsets.zero,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadiusGeometry.circular(
                                      20,
                                    ),
                                  ),
                                ),
                                child: Text(
                                  'Tambah',
                                  style: TextStyle(fontSize: 12),
                                ),
                              ),
                            ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: cart.items.isEmpty
          ? null
          : Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => CheckoutPage()),
                    );
                  },
                  child: Container(
                    margin: EdgeInsets.symmetric(horizontal: 24),
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      spacing: 12,
                      children: [
                        Icon(LucideIcons.shoppingCart, color: Colors.white),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              RegularText.semiBold(
                                text: '${cart.items.length} item',
                                color: Colors.white,
                              ),
                              RegularText.semiBold(
                                text: NumberFormat.currency(
                                  locale: 'id',
                                  symbol: 'Rp ',
                                ).format(cart.totalPrice),
                                color: Colors.white,
                              ),
                            ],
                          ),
                        ),
                        Icon(LucideIcons.chevronRight, color: Colors.white),
                      ],
                    ),
                  ),
                ),
              ],
            ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
