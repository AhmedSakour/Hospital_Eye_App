// consultations.zip/consultations/presentation/manager/consultations_cubit/consultations_cubit.dart

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_app/core/utils/get_custom_box_decoration.dart';
import 'package:hospital_app/core/widgets/custom_empty_view.dart';
import 'package:hospital_app/core/widgets/custom_error_view.dart';
import 'package:hospital_app/core/widgets/custom_loading_view.dart';
import 'package:hospital_app/features/consultations/presentation/manager/consultations_cubit/consultations_cubit.dart';
import 'package:hospital_app/features/consultations/presentation/manager/consultations_cubit/consultations_state.dart';
import 'package:hospital_app/features/consultations/presentation/views/widgets/consultation_card.dart';

class ConsultationsBody extends StatelessWidget {
  const ConsultationsBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: getCustomBoxDecoration(),
      child: BlocConsumer<ConsultationsCubit, ConsultationsState>(
        builder: (context, state) {
          if (state is ConsultationsLoading) {
            return const CustomLoadingView(
              height: 170,
            );
          }
          if (state is ConsultationsError) {
            return CustomErrorView(
              message: state.message,
              onPressed: () {
                context.read<ConsultationsCubit>().fetchConsultations();
              },
            );
          }
          if (state is ConsultationsEmpty) {
            return const CustomEmptyView(
              message: 'لا توجد استشارات حاليًا.',
            );
          }
          if (state is ConsultationsLoaded) {
            return ListView.builder(
              itemCount: state.consultations.length,
              itemBuilder: (context, index) => ConsultationCard(
                  consultationsEntity: state.consultations[index]),
            );
          }
          return const SizedBox.shrink();
        },
        listener: (BuildContext context, ConsultationsState state) {
          if (state is AddRatingToConsultationsSuccess) {
            Navigator.pop(context);
            context.read<ConsultationsCubit>().fetchConsultations();
          }
          if (state is AddRatingToConsultationsFailure) {
            Navigator.pop(context);
            ScaffoldMessenger.of(context)
                .showSnackBar(const SnackBar(content: Text('حدث خطأ ما')));
          }
        },
      ),
    );
  }
}
