import 'package:intl/intl.dart';

extension CurrencyExtensions on double {
  String get currency => NumberFormat.currency(
    locale: 'id',
    symbol: 'Rp ',
    decimalDigits: 0,
  ).format(this);
}
