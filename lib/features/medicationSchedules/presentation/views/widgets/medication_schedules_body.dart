// medication_schedules.zip/medication_schedules/presentation/manager/medication_schedules_cubit/medication_schedules_cubit.dart

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_app/core/utils/get_custom_box_decoration.dart';
import 'package:hospital_app/core/widgets/custom_empty_view.dart';
import 'package:hospital_app/core/widgets/custom_error_view.dart';
import 'package:hospital_app/core/widgets/custom_loading_view.dart';
import 'package:hospital_app/features/medicationSchedules/presentation/manager/cubit/medicationschedules_cubit.dart';
import 'package:hospital_app/features/medicationSchedules/presentation/manager/cubit/medicationschedules_state.dart';
import 'package:hospital_app/features/medicationSchedules/presentation/views/widgets/medication_schedule_card.dart';

class MedicationSchedulesBody extends StatelessWidget {
  const MedicationSchedulesBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: getCustomBoxDecoration(),
      child: BlocBuilder<MedicationSchedulesCubit, MedicationSchedulesState>(
        builder: (context, state) {
          if (state is MedicationSchedulesLoading) {
            return const CustomLoadingView(
              height: 250,
            );
          }
          if (state is MedicationSchedulesError) {
            return CustomErrorView(
              message: state.message,
              onPressed: () {
                context
                    .read<MedicationSchedulesCubit>()
                    .fetchMedicationSchedules();
              },
            );
          }
          if (state is MedicationSchedulesEmpty) {
            return const CustomEmptyView(
              message: 'لا توجد جداول أدوية حاليًا.',
            );
          }
          if (state is MedicationSchedulesLoaded) {
            return ListView.builder(
              itemCount: state.medicationSchedules.length,
              itemBuilder: (context, index) => MedicationScheduleCard(
                  medicationSchedulesEntity: state.medicationSchedules[index]),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
