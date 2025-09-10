import 'package:flutter/material.dart';
import 'package:hospital_app/core/themes/app_colors.dart';
import 'package:hospital_app/core/themes/app_styles.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.title,
    this.onTap,
    required this.backgroundColor,
    this.isLoading = false,
    this.border,
    this.textStyle,
  });
  final String title;
  final bool isLoading;
  final Function()? onTap;
  final Color backgroundColor;
  final BoxBorder? border;
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: MediaQuery.of(context).size.width / 1.2,
        height: MediaQuery.of(context).size.height / 13,
        decoration: BoxDecoration(
            border: border,
            color: isLoading
                ? AppColors.greyColor.withOpacity(0.2)
                : backgroundColor,
            borderRadius: BorderRadius.circular(16)),
        child: isLoading
            ? const Center(
                child: SizedBox(
                  height: 24,
                  width: 24,
                  child: CircularProgressIndicator(
                    color: AppColors.whiteColor,
                    strokeWidth: 3,
                  ),
                ),
              )
            : Center(
                child: Text(
                title,
                style: textStyle ??
                    AppStyles.bold17.copyWith(color: AppColors.whiteColor),
              )),
      ),
    );
  }
}
