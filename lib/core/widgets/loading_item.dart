import 'package:flutter/material.dart';
import 'package:hospital_app/core/themes/app_colors.dart';
import 'package:hospital_app/core/widgets/custom_fading_animation.dart';

class LoadingItem extends StatelessWidget {
  const LoadingItem({
    super.key,
    required this.height,
  });
  final double height;

  @override
  Widget build(BuildContext context) {
    return CustomFadingAnimation(
        child: Container(
      margin: const EdgeInsets.symmetric(horizontal: 8),
      height: height,
      decoration: BoxDecoration(
          color: AppColors.blueColor.withOpacity(0.3),
          borderRadius: BorderRadius.circular(16)),
    ));
  }
}
