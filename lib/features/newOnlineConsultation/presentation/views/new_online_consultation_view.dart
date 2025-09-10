import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_app/core/widgets/custom_app_bar.dart';
import 'package:hospital_app/features/doctors/data/repos_impl/doctors_repos_impl.dart';
import 'package:hospital_app/features/newOnlineConsultation/data/repos_impl/new_online_consultation_repo_impl.dart';
import 'package:hospital_app/features/newOnlineConsultation/presentation/manager/new_online_consultation_cubit/newonlineconsultation_cubit.dart';
import 'package:hospital_app/features/newOnlineConsultation/presentation/views/widgets/new_online_consultation_body.dart';

class NewOnlineConsultationView extends StatelessWidget {
  const NewOnlineConsultationView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => NewOnlineConsultationCubit(
          NewOnlineConsultationRepoImpl(), DoctorsReposImpl())
        ..fetchDoctors(),
      child: const Scaffold(
        appBar: CustomAppBar(
          title: 'استشارة جديدة عبر الإنترنت',
        ),
        body: NewOnlineConsultationBody(),
      ),
    );
  }
}
