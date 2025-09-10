import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_app/core/utils/get_custom_box_decoration.dart';
import 'package:hospital_app/core/widgets/custom_empty_view.dart';
import 'package:hospital_app/core/widgets/custom_error_view.dart';
import 'package:hospital_app/core/widgets/custom_loading_view.dart';
import 'package:hospital_app/features/medicalRecords/presentation/manager/medicalRecords_cubit/medicalrecords_cubit.dart';
import 'package:hospital_app/features/medicalRecords/presentation/manager/medicalRecords_cubit/medicalrecords_state.dart';
import 'package:hospital_app/features/medicalRecords/presentation/views/widgets/medical_record_card.dart';

class MedicalRecordsBody extends StatelessWidget {
  const MedicalRecordsBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: getCustomBoxDecoration(),
      child: BlocBuilder<MedicalRecordsCubit, MedicalRecordsState>(
        builder: (context, state) {
          if (state is MedicalRecordsLoading) {
            return const CustomLoadingView(
              height: 150,
            );
          }
          if (state is MedicalRecordsError) {
            return CustomErrorView(
              message: state.message,
              onPressed: () {
                context.read<MedicalRecordsCubit>().fetchMedicalRecords();
              },
            );
          }
          if (state is MedicalRecordsEmpty) {
            return const CustomEmptyView(
              message: 'لا توجد سجلات طبية حاليًا.',
            );
          }
          if (state is MedicalRecordsLoaded) {
            return ListView.builder(
              itemCount: state.medicalRecords.length,
              itemBuilder: (context, index) => MedicalRecordCard(
                  medicalRecordEntity: state.medicalRecords[index]),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
