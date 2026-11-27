import 'package:flutter/material.dart';

class RegularText extends StatelessWidget {
  final String text;
  final Color? color;
  final double? size;
  final TextAlign? textAlign;
  final FontWeight? weight;

  const RegularText({
    super.key,
    required this.text,
    this.color,
    this.size,
    this.textAlign,
    this.weight,
  });

  factory RegularText.semiBold({
    required String text,
    Color? color,
    double? size,
    TextAlign? textAlign,
  }) {
    return RegularText(
      text: text,
      color: color,
      size: size,
      textAlign: textAlign,
      weight: FontWeight.w600,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      style: Theme.of(context).textTheme.bodyMedium
          ?.copyWith(fontSize: size, color: color, fontWeight: weight),
    );
  }
}
