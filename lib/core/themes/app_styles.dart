import 'package:flutter/material.dart';
import 'package:hospital_app/core/themes/app_colors.dart';

abstract class AppStyles {
  static TextStyle bold28 = const TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    color: AppColors.blueColor,
    letterSpacing: 1.2,
  );
  static TextStyle bold17 = const TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.bold,
    color: AppColors.greyColor,
    letterSpacing: 1.2,
  );
  static TextStyle regular20 = const TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w400,
    color: AppColors.whiteColor,
  );
  static TextStyle regular18 = const TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w400,
    color: AppColors.blueColor,
  );
  static TextStyle regular15 = const TextStyle(
    color: AppColors.blueColor,
    fontWeight: FontWeight.w400,
    fontSize: 15,
  );
  static TextStyle semiBold17 = const TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w600,
    color: AppColors.blueColor,
  );
}
