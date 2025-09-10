import 'package:flutter/material.dart';
import 'package:hospital_app/core/themes/app_colors.dart';
import 'package:hospital_app/core/themes/app_styles.dart';

class HeaderSection extends StatelessWidget {
  const HeaderSection({
    super.key,
    required Animation<double> scaleAnimation,
  }) : _scaleAnimation = scaleAnimation;

  final Animation<double> _scaleAnimation;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ScaleTransition(
          scale: _scaleAnimation,
          child: Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: AppColors.whiteColor.withOpacity(0.9),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColors.blueColor.withOpacity(0.5),
                  blurRadius: 15,
                  spreadRadius: 5,
                ),
              ],
            ),
            child: Icon(
              Icons.remove_red_eye,
              size: 100,
              color: AppColors.blueColor,
            ),
          ),
        ),
        const SizedBox(height: 30),
        Text(
          "مشفى العيون",
          style: AppStyles.bold28,
        ),
        Text("بوابة المرضى",
            style: AppStyles.regular18.copyWith(color: AppColors.greyColor)),
      ],
    );
  }
}
