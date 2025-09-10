// online_consultations.zip/online_consultations/presentation/manager/online_consultations_cubit/online_consultations_cubit.dart

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_app/core/utils/get_custom_box_decoration.dart';
import 'package:hospital_app/core/widgets/custom_empty_view.dart';
import 'package:hospital_app/core/widgets/custom_error_view.dart';
import 'package:hospital_app/core/widgets/custom_loading_view.dart';
import 'package:hospital_app/features/onlineConsultations/presentation/manager/cubit/onlineconsultations_cubit.dart';
import 'package:hospital_app/features/onlineConsultations/presentation/manager/cubit/onlineconsultations_state.dart';
import 'package:hospital_app/features/onlineConsultations/presentation/views/widgets/online_consultation_card.dart';

class OnlineConsultationsBody extends StatelessWidget {
  const OnlineConsultationsBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: getCustomBoxDecoration(),
      child: BlocBuilder<OnlineConsultationsCubit, OnlineConsultationsState>(
        builder: (context, state) {
          if (state is OnlineConsultationsLoading) {
            return const CustomLoadingView(
              height: 200,
            );
          } else if (state is OnlineConsultationsError) {
            return CustomErrorView(
              message: state.message,
              onPressed: () {
                context
                    .read<OnlineConsultationsCubit>()
                    .fetchOnlineConsultations();
              },
            );
          } else if (state is OnlineConsultationsEmpty) {
            return const CustomEmptyView(
              message: 'لا توجد استشارات عبر الإنترنت حاليًا.',
            );
          } else if (state is OnlineConsultationsLoaded) {
            return ListView.builder(
              itemCount: state.onlineConsultations.length,
              itemBuilder: (context, index) {
                return OnlineConsultationCard(
                    onlineconsultationsEntity:
                        state.onlineConsultations[index]);
              },
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
