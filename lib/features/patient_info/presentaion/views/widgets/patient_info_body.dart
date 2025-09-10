import 'package:flutter/material.dart';
import 'package:hospital_app/core/themes/app_colors.dart';
import 'package:hospital_app/features/patient_info/presentaion/views/widgets/patient_detial_list.dart';

class PatientInfoBody extends StatelessWidget {
  const PatientInfoBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.lightBlue, AppColors.lightSky],
        ),
      ),
      child: const PatientDetailsList(),
    );
  }
}
