extension CurrencyExt on num {
  /// Returns a formatted currency string.
  ///
  /// If the number is 1234.56, it will return 'Rs 1234.56'.
  ///
  /// If the number is 1234.00, it will return 'Rs 1234'.
  ///
  /// If the number is 1234.50, it will return 'Rs 1234.5'.
  String get asCurrency {
    final formatted = toStringAsFixed(2);
    if (formatted.endsWith('.00')) {
      return '\$${formatted.substring(0, formatted.length - 3)}';
    } else if (formatted.endsWith('0')) {
      return '\$${formatted.substring(0, formatted.length - 1)}';
    } else {
      return '\$$formatted';
    }
  }
}
