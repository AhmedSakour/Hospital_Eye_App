import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hospital_app/core/themes/app_colors.dart';

abstract class AppTheme {
  static ThemeData lightTheme(context) {
    return ThemeData(
        textTheme: GoogleFonts.cairoTextTheme(
            Theme.of(context).textTheme.apply(bodyColor: AppColors.blackColor)),
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.whiteColor,
        ),
        brightness: Brightness.light,
        colorScheme: const ColorScheme.light(
          primary: AppColors.primaryLightColor,
          onPrimary: AppColors.blackColor,
          primaryContainer: AppColors.primaryLightColor,
        ));
  }
}
