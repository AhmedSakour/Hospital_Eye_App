// consultations.zip/consultations/presentation/manager/consultations_cubit/consultations_cubit.dart

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_app/core/widgets/custom_app_bar.dart';
import 'package:hospital_app/features/consultations/data/repos_impl/consultations_repo_impl.dart';
import 'package:hospital_app/features/consultations/presentation/manager/consultations_cubit/consultations_cubit.dart';
import 'package:hospital_app/features/consultations/presentation/views/widgets/consultations_body.dart';

class ConsultationsView extends StatelessWidget {
  const ConsultationsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          ConsultationsCubit(ConsultationsRepoImpl())..fetchConsultations(),
      child: const Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
          appBar: CustomAppBar(
            title: 'الاستشارات',
          ),
          body: ConsultationsBody(),
        ),
      ),
    );
  }
}
