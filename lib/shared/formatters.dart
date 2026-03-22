import 'package:intl/intl.dart';

/// Formats amounts for display (grouping; currency symbol kept neutral for v1).
String formatMoney(double value) {
  final fmt = NumberFormat.decimalPatternDigits(
    decimalDigits: value == value.roundToDouble() ? 0 : 2,
  );
  return fmt.format(value);
}
