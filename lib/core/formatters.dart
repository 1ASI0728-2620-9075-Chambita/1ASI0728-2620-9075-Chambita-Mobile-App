import 'package:intl/intl.dart';

/// S/ 450.00 — amounts in soles use the decimal point in both languages, as in Peru.
String formatMoney(num? amount, String languageCode) {
  if (amount == null) return '—';
  return 'S/ ${NumberFormat('#,##0.00', 'en_US').format(amount)}';
}

/// 24 de noviembre de 2026 / November 24, 2026
String formatDate(String? isoDate, String languageCode) {
  if (isoDate == null) return '—';
  final date = DateTime.parse(isoDate).toLocal();
  return DateFormat.yMMMMd(languageCode == 'en' ? 'en_US' : 'es').format(date);
}

/// Whole days from today until the date (negative when it already passed).
int daysUntil(String isoDate, {DateTime? today}) {
  final now = today ?? DateTime.now();
  final start = DateTime(now.year, now.month, now.day);
  final target = DateTime.parse(isoDate);
  return DateTime(target.year, target.month, target.day).difference(start).inDays;
}

String initials(String? fullName) => (fullName ?? '')
    .split(RegExp(r'\s+'))
    .where((part) => part.isNotEmpty)
    .take(2)
    .map((part) => part[0].toUpperCase())
    .join();
