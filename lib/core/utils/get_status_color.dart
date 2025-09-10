import 'package:flutter/material.dart';
import 'package:hospital_app/core/themes/app_colors.dart';

Color getStatusColor(String status) {
  switch (status.toLowerCase()) {
    case 'paid':
      return Colors.green.shade700;
    case 'due':
      return Colors.red.shade700;
    case 'confirmed':
      return AppColors.greenColor;
    case 'pending':
      return AppColors.orangeColor;
    case 'cancelled':
      return AppColors.redColor;
    case 'answered':
      return Colors.green.shade700;
    case 'new':
      return Colors.blue.shade700;
    default:
      return Colors.grey.shade700;
  }
}
