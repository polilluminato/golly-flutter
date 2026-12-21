import 'package:intl/intl.dart';

final NumberFormat _oneDecimal = NumberFormat('0.0', 'it');

String formatGb(int mb) => _oneDecimal.format(mb / 1024);

/// Decimal GB, the unit used by download pages and data plans.
String formatFileSizeGb(int bytes) => _oneDecimal.format(bytes / 1e9);
