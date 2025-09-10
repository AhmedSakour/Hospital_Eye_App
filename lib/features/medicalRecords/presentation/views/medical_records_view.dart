import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_app/core/widgets/custom_app_bar.dart';
import 'package:hospital_app/features/medicalRecords/data/repos_impl/medical_records_repo_impl.dart';
import 'package:hospital_app/features/medicalRecords/presentation/manager/medicalRecords_cubit/medicalrecords_cubit.dart';
import 'package:hospital_app/features/medicalRecords/presentation/views/widgets/medical_records_body.dart';

class MedicalRecordsView extends StatelessWidget {
  const MedicalRecordsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          MedicalRecordsCubit(MedicalRecordsRepoImpl())..fetchMedicalRecords(),
      child: const Scaffold(
        appBar: CustomAppBar(
          title: 'السجلات الطبية',
        ),
        body: MedicalRecordsBody(),
      ),
    );
  }
}
