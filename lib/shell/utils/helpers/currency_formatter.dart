/// Extension on [double] to format values as currency strings.
///
/// Produces strings like `EGP 1,520.00`, `-EGP 280.00`, or `+EGP 1,800.00`.
extension CurrencyFormatter on double {
  /// Formats the value as a currency string with EGP sign and
  /// comma-separated thousands (e.g. `EGP 2,793.51`).
  String toCurrency() {
    final isNegative = this < 0;
    final absValue = abs();
    final parts = absValue.toStringAsFixed(2).split('.');
    final intPart = parts[0];
    final decPart = parts[1];

    final buffer = StringBuffer();
    for (int i = 0; i < intPart.length; i++) {
      if (i > 0 && (intPart.length - i) % 3 == 0) buffer.write(',');
      buffer.write(intPart[i]);
    }

    return '${isNegative ? '-' : ''}EGP ${buffer.toString()}.$decPart';
  }

  /// Formats the value as a signed currency string
  /// (e.g. `+EGP 1,800.00` or `-EGP 280.00`).
  String toSignedCurrency() {
    final prefix = this >= 0 ? '+' : '-';
    final absValue = abs();
    final parts = absValue.toStringAsFixed(2).split('.');
    final intPart = parts[0];
    final decPart = parts[1];

    final buffer = StringBuffer();
    for (int i = 0; i < intPart.length; i++) {
      if (i > 0 && (intPart.length - i) % 3 == 0) buffer.write(',');
      buffer.write(intPart[i]);
    }

    return '${prefix}EGP ${buffer.toString()}.$decPart';
  }
}
