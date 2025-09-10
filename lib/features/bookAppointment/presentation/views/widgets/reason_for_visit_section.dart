import 'package:flutter/material.dart';
import 'package:hospital_app/core/themes/app_colors.dart';
import 'package:hospital_app/core/themes/app_styles.dart';

class ReasonForVisitSection extends StatelessWidget {
  final TextEditingController controller;

  const ReasonForVisitSection({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("سبب الزيارة:", style: AppStyles.semiBold17),
        const SizedBox(height: 12),
        TextField(
          controller: controller,
          decoration: InputDecoration(
            labelText: "اكتب سبب زيارتك...",
            hintText: "مثال: فحص روتيني، ألم في العين، مشكلة في الرؤية...",
            hintStyle: const TextStyle(color: AppColors.greyColor),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide:
                  const BorderSide(color: AppColors.blueColor, width: 2),
            ),
            filled: true,
            fillColor: AppColors.whiteColor.withOpacity(0.9),
          ),
          maxLines: 4,
          minLines: 2,
        ),
      ],
    );
  }
}
