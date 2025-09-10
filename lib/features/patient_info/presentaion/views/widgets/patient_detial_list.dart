import 'package:flutter/material.dart';
import 'package:hospital_app/features/patient_info/presentaion/views/widgets/patient_detail.dart';
import 'package:hospital_app/features/patient_info/presentaion/views/widgets/patient_detial_card.dart';

class PatientDetailsList extends StatelessWidget {
  const PatientDetailsList({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: patientDetails.length,
      padding: const EdgeInsets.all(16),
      itemBuilder: (context, index) {
        final item = patientDetails[index];
        return PatientDetailCard(
          icon: item['icon'],
          label: item['label'],
          value: item['value'],
        );
      },
    );
  }
}
