// medication_schedules.zip/medication_schedules/presentation/manager/medication_schedules_cubit/medication_schedules_cubit.dart

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_app/core/widgets/custom_app_bar.dart';
import 'package:hospital_app/features/medicationSchedules/data/repos_impl/medication_schedules_repo_impl.dart';
import 'package:hospital_app/features/medicationSchedules/presentation/manager/cubit/medicationschedules_cubit.dart';
import 'package:hospital_app/features/medicationSchedules/presentation/views/widgets/medication_schedules_body.dart';

class MedicationSchedulesView extends StatelessWidget {
  const MedicationSchedulesView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => MedicationSchedulesCubit(MedicationSchedulesRepoImpl())
        ..fetchMedicationSchedules(),
      child: const Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
          appBar: CustomAppBar(
            title: 'جداول الأدوية',
          ),
          body: MedicationSchedulesBody(),
        ),
      ),
    );
  }
}
