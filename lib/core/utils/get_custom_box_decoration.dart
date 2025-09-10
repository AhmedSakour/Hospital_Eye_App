import 'package:flutter/material.dart';
import 'package:hospital_app/core/themes/app_colors.dart';

BoxDecoration getCustomBoxDecoration() {
  return BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [AppColors.lightBlue, AppColors.lightSky],
    ),
  );
}
