import 'package:dotted_line/dotted_line.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:sesi05/colors.dart';
import 'package:sesi05/components/regular_text.dart';
import 'package:sesi05/components/summary_row.dart';
import 'package:sesi05/pages/sections/item_checkout_section.dart'; // Sesuaikan dengan path Anda
import 'package:sesi05/providers/cart_provider.dart';

class CheckoutPage extends StatelessWidget {
  const CheckoutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final formattedTotal = NumberFormat.currency(
      locale: 'id',
      symbol: 'Rp ',
      decimalDigits: 0,
    ).format(cart.totalPrice);

    return Scaffold(
      appBar: AppBar(title: Text('Daftar Pesanan')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          spacing: 12,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                RegularText.semiBold(text: 'Pesanan', color: Colors.black),
                TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    //minimumSize: Size.zero,
                  ),
                  child: RegularText.semiBold(
                    text: '+ Diskon',
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
            const Divider(height: 12, thickness: 0.5),
            const ItemCheckoutSection(),

            // Align(
            //   alignment: Alignment.centerLeft,
            //   child: Column(
            //     spacing: 12,
            //     crossAxisAlignment: CrossAxisAlignment.start,
            //     children: [
            //       RegularText.semiBold(text: 'Green Brocolli'),
            //       RegularText.semiBold(text: '25.000/pcs'),
            //     ],
            //   ),
            // ),

            // //const SizedBox(height: 12),
            // Row(
            //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //   children: [
            //     OutlinedButton(
            //       onPressed: () {},
            //       style: OutlinedButton.styleFrom(
            //         foregroundColor: AppColors.primary,
            //         side: BorderSide(color: AppColors.primary, width: 2),
            //         shape: RoundedRectangleBorder(
            //           borderRadius: BorderRadiusGeometry.circular(12),
            //         ),
            //         padding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            //       ),
            //       child: Text('+ Catatan'),
            //     ),
            //     Row(
            //       //mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //       children: [
            //         Container(
            //           width: 106,
            //           height: 36,
            //           decoration: BoxDecoration(
            //             color: Colors.grey.shade100,
            //             borderRadius: BorderRadius.circular(8),
            //           ),
            //           child: Row(
            //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //             children: [
            //               SizedBox(
            //                 width: 36,
            //                 height: 36,
            //                 child: OutlinedButton(
            //                   onPressed: () {},
            //                   style: OutlinedButton.styleFrom(
            //                     padding: EdgeInsets.zero,
            //                     backgroundColor: Colors.white,
            //                     side: BorderSide(color: AppColors.primary),
            //                     shape: RoundedRectangleBorder(
            //                       borderRadius: BorderRadiusGeometry.circular(
            //                         8,
            //                       ),
            //                     ),
            //                   ),
            //                   child: Icon(
            //                     Icons.remove,
            //                     size: 18,
            //                     color: AppColors.primary,
            //                   ),
            //                 ),
            //               ),
            //               RegularText.semiBold(text: '3'),
            //               SizedBox(
            //                 width: 36,
            //                 height: 36,
            //                 child: OutlinedButton(
            //                   onPressed: () {},
            //                   style: OutlinedButton.styleFrom(
            //                     padding: EdgeInsets.zero,
            //                     backgroundColor: Colors.white,
            //                     side: BorderSide(color: AppColors.primary),
            //                     shape: RoundedRectangleBorder(
            //                       borderRadius: BorderRadiusGeometry.circular(
            //                         8,
            //                       ),
            //                     ),
            //                   ),
            //                   child: Icon(
            //                     Icons.add,
            //                     size: 18,
            //                     color: AppColors.primary,
            //                   ),
            //                 ),
            //               ),
            //             ],
            //           ),
            //         ),
            //       ],
            //     ),
            //   ],
            // ),
            //const SizedBox(height: 12),
            DecoratedBox(
              decoration: BoxDecoration(color: Colors.grey.shade100),
              child: SizedBox(height: 10, width: double.infinity),
            ),

            Column(
              spacing: 12,
              children: [
                SummaryRow(
                  label: 'Jumlah Pesanan',
                  value: '${cart.items.length}',
                ),
                SummaryRow(label: 'Subtotal', value: formattedTotal),
                SummaryRow(label: 'Pajak', value: 'Rp 0'),
                SummaryRow(label: 'Diskon', value: 'Rp 0'),
                DottedLine(
                  dashLength: 5,
                  dashGapLength: 4,
                  lineThickness: 1,
                  dashColor: Colors.grey.shade100,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    RegularText.semiBold(text: 'Estimasi Tagihan'),
                    RegularText.semiBold(text: formattedTotal),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(
            top: BorderSide(color: Colors.grey.shade100, width: 1),
          ),
        ),
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
        child: SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.primary,
                        side: BorderSide(color: AppColors.primary, width: 1),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(12),
                        ),
                      ),
                      child: RegularText.semiBold(
                        text: 'Draft',
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.primary,
                        side: BorderSide(color: AppColors.primary, width: 1),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(12),
                        ),
                      ),
                      child: RegularText.semiBold(
                        text: 'Hapus',
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      showDragHandle: true,
                      backgroundColor: Colors.white,
                      builder: (_) {
                        return Container(
                          height: 200,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(12),
                            ),
                          ),
                          child: SingleChildScrollView(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              spacing: 24,
                              children: [
                                RegularText.semiBold(
                                  text: 'Tentukan Nilai Diskon',
                                ),
                                DecoratedBox(
                                  decoration: BoxDecoration(
                                    color: Colors.grey.shade100,
                                    borderRadius: BorderRadius.circular(2),
                                  ),
                                  child: SizedBox(
                                    height: 36,
                                    child: Align(
                                      alignment: Alignment.centerLeft,
                                      child: Padding(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 16,
                                        ),
                                        child: RegularText.semiBold(
                                          text: '15%',
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                ElevatedButton(
                                  onPressed: () {},
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppColors.primary,
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 20,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadiusGeometry.circular(12),
                                    ),
                                  ),
                                  child: RegularText.semiBold(
                                    text: 'Terapkan',
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    side: BorderSide(color: AppColors.primary),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(12),
                    ),
                  ),
                  child: RegularText.semiBold(
                    text: 'Lanjutkan',
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
