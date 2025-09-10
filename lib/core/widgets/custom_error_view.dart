import 'package:flutter/material.dart';
import 'package:hospital_app/core/themes/app_colors.dart';

class CustomErrorView extends StatelessWidget {
  final String message;
  final Function()? onPressed;
  const CustomErrorView({super.key, required this.message, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline,
                color: AppColors.redColor, size: 50),
            const SizedBox(height: 10),
            Text(message, textAlign: TextAlign.center),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                  side: const BorderSide(width: 0.1),
                  elevation: 3,
                  shadowColor: AppColors.greyColor),
              onPressed: onPressed,
              icon: const Icon(Icons.refresh),
              label: const Text("إعادة المحاولة"),
            ),
          ],
        ),
      ),
    );
  }
}
