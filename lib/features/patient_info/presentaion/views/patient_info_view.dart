import 'package:flutter/material.dart';
import 'package:hospital_app/core/widgets/custom_app_bar.dart';
import 'package:hospital_app/features/patient_info/presentaion/views/widgets/patient_info_body.dart';

class PatientInfoView extends StatelessWidget {
  const PatientInfoView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: CustomAppBar(title: 'معلوماتي الشخصية'),
        body: PatientInfoBody(),
      ),
    );
  }
}
