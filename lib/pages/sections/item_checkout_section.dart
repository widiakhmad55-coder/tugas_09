import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sesi05/colors.dart';
import 'package:sesi05/components/regular_text.dart';
import 'package:sesi05/extentions/currency_extensions.dart';
import 'package:sesi05/providers/cart_provider.dart';

class ItemCheckoutSection extends StatelessWidget {
  const ItemCheckoutSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<CartProvider>(
      builder: (context, cart, child) {
        return ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: cart.items.length,
          separatorBuilder: (context, index) {
            return const SizedBox(height: 12);
          },
          itemBuilder: (context, index) {
            final item = cart.items[index];

            return Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // 2. Gambar produk di sebelah kiri
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset(
                    item.image,
                    width: 48,
                    height: 48,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 12),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      RegularText.semiBold(text: item.name),
                      RegularText.semiBold(
                        text: '${item.price.currency}/${item.unit}',
                      ),
                    ],
                  ),
                ),

                //const SizedBox(height: 12),
                // OutlinedButton(
                //   onPressed: () {},
                //   style: OutlinedButton.styleFrom(
                //     foregroundColor: AppColors.primary,
                //     side: BorderSide(color: AppColors.primary, width: 2),
                //     shape: RoundedRectangleBorder(
                //       borderRadius: BorderRadiusGeometry.circular(12),
                //     ),
                //     padding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                //   ),
                //   child: Text('+ Catatan'),
                // ),
                //mainAxisAlignment: MainAxisAlignment.spaceBetween,
                Row(
                  children: [
                    SizedBox(
                      width: 36,
                      height: 36,
                      child: OutlinedButton(
                        onPressed: () {
                          cart.decrementProduct(item.id);
                          if (cart.items.isEmpty) {
                            Navigator.pop(context);
                          }
                        },
                        style: OutlinedButton.styleFrom(
                          padding: EdgeInsets.zero,
                          backgroundColor: Colors.white,
                          side: const BorderSide(color: Colors.red, width: 1.8),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(8),
                          ),
                        ),
                        child: Icon(Icons.remove, size: 18, color: Colors.red),
                      ),
                    ),

                    // Angka Quantity di tengah
                    SizedBox(
                      width: 32,
                      child: Center(
                        child: RegularText.semiBold(
                          text: '${item.qty.toInt()}',
                        ),
                      ),
                    ),

                    // Tombol '+'
                    SizedBox(
                      width: 36,
                      height: 36,
                      child: OutlinedButton(
                        onPressed: () {
                          cart.incrementProduct(item.id);
                        },
                        style: OutlinedButton.styleFrom(
                          padding: EdgeInsets.zero,
                          backgroundColor: Colors.white,
                          side: BorderSide(
                            color: AppColors.primary,
                            width: 1.8,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(8),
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
              ],
            );
          },
        );
      },
    );
  }
}
