import 'package:intl/intl.dart';

final NumberFormat _oneDecimal = NumberFormat('0.0', 'it');

String formatGb(int mb) => _oneDecimal.format(mb / 1024);

/// Decimal GB, the unit used by download pages and data plans.
String formatFileSizeGb(int bytes) => _oneDecimal.format(bytes / 1e9);

/// For values below a threshold: rounded down, so they never read as enough.
String formatGbDown(int mb) => _oneDecimal.format((mb / 1024 * 10).floor() / 10);

/// For space still to free: rounded up, so freeing it is always enough.
String formatGbUp(int mb) => _oneDecimal.format((mb / 1024 * 10).ceil() / 10);
