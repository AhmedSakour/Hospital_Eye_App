import 'package:flutter/material.dart';
import 'package:hospital_app/core/themes/app_colors.dart';
import 'package:hospital_app/core/themes/app_styles.dart';

class WelcomeSection extends StatelessWidget {
  final String patientFirstName;

  const WelcomeSection({super.key, required this.patientFirstName});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('أهلاً بك، $patientFirstName!', style: AppStyles.bold28),
          const SizedBox(height: 8),
          Text('كيف يمكننا مساعدتك اليوم؟',
              style: AppStyles.regular18.copyWith(color: AppColors.greyColor)),
        ],
      ),
    );
  }
}
