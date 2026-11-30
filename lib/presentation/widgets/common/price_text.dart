import 'package:flutter/material.dart';

import '../../../core/utils/price_formatter.dart';

/// Displays a price with its currency symbol, e.g. `$39.99`.
class PriceText extends StatelessWidget {
  final double price;
  final String currency;
  final TextStyle style;

  const PriceText({
    super.key,
    required this.price,
    required this.currency,
    required this.style,
  });

  @override
  Widget build(BuildContext context) {
    return Text(formatPrice(price, currency), maxLines: 1, style: style);
  }
}
