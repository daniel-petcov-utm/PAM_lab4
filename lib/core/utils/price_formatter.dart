/// Formats a price with its currency symbol, e.g. `39.99, USD` -> `$39.99`.
String formatPrice(double price, String currency) {
  final symbol = switch (currency.toUpperCase()) {
    'USD' => r'$',
    'EUR' => '€',
    'GBP' => '£',
    _ => '$currency ',
  };

  return '$symbol${price.toStringAsFixed(2)}';
}
