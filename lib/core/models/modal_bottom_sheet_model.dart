import 'package:flutter/material.dart';
import 'package:hospital_app/core/themes/app_colors.dart';

class ModalBottomSheetModel {
  final String title;
  final String descritpion;
  final IconData icon;
  final Function()? onTap;
  final Color backgroundColorIcon;

  ModalBottomSheetModel(
      {required this.title,
      required this.descritpion,
      required this.icon,
      this.onTap,
      this.backgroundColorIcon = AppColors.blueColor});
}
