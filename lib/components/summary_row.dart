import 'package:flutter/material.dart';
import 'package:sesi05/components/regular_text.dart';

class SummaryRow extends StatelessWidget {
  final String label;
  final String value;

  const SummaryRow({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        RegularText(text: label),
        RegularText.semiBold(text: value),
      ],
    );
  }
}
