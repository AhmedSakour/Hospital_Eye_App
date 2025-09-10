// online_consultations.zip/online_consultations/presentation/manager/online_consultations_cubit/online_consultations_cubit.dart

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_app/core/widgets/custom_app_bar.dart';
import 'package:hospital_app/features/onlineConsultations/data/repos_impl/online_consultations_repo_impl.dart';
import 'package:hospital_app/features/onlineConsultations/presentation/manager/cubit/onlineconsultations_cubit.dart';
import 'package:hospital_app/features/onlineConsultations/presentation/views/widgets/online_consultations_body.dart';

class OnlineConsultationsView extends StatelessWidget {
  const OnlineConsultationsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => OnlineConsultationsCubit(OnlineConsultationsRepoImpl())
        ..fetchOnlineConsultations(),
      child: const Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
          appBar: CustomAppBar(
            title: 'الاستشارات عبر الإنترنت',
          ),
          body: OnlineConsultationsBody(),
        ),
      ),
    );
  }
}
