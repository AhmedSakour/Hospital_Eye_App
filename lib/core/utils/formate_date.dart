// // consultations.zip/consultations/presentation/manager/consultations_cubit/consultations_cubit.dart

// String? formateDate(var date) {
//   try {
//     final dateTime = DateTime.parse(date ?? '');
//     final formattedDate =
//         '${dateTime.year}-${dateTime.month.toString().padLeft(2, '0')}-${dateTime.day.toString().padLeft(2, '0')}';
//     return formattedDate;
//   } catch (e) {}
//   return null;
// }
import 'dart:developer';

import 'package:intl/intl.dart';

String? formateDate(String? rawDate) {
  if (rawDate == null || rawDate.isEmpty) return null;

  // First, try DateTime.parse (ISO 8601)
  try {
    final dateTime = DateTime.parse(rawDate);
    return '${dateTime.year}-${dateTime.month.toString().padLeft(2, '0')}-${dateTime.day.toString().padLeft(2, '0')}';
  } catch (_) {
    // ignore, try custom formats
  }

  // List of possible custom formats
  final formats = [
    'M/d/yyyy h:mm:ss a', // 8/17/2025 5:29:17 AM
    'yyyy-MM-dd HH:mm', // 2025-08-08 04:38
    // add more as needed
  ];

  for (var format in formats) {
    try {
      final dateTime = DateFormat(format).parse(rawDate);
      return '${dateTime.year}-${dateTime.month.toString().padLeft(2, '0')}-${dateTime.day.toString().padLeft(2, '0')}';
    } catch (_) {}
  }

  log('Error parsing date: $rawDate');
  return '';
}
