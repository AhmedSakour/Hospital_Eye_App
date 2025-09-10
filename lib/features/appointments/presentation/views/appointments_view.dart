import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_app/core/widgets/custom_app_bar.dart';
import 'package:hospital_app/features/appointments/data/repos_impl/appointments_repos_impl.dart';
import 'package:hospital_app/features/appointments/presentation/manager/appointments_cubit/appointments_cubit.dart';

import 'widgets/appointments_body.dart';

class AppointmentsView extends StatelessWidget {
  const AppointmentsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          AppointmentsCubit(AppointmentsRepoImpl())..fetchAppointments(),
      child: const Scaffold(
        appBar: CustomAppBar(
          title: 'مواعيدي',
        ),
        body: AppointmentsBody(),
      ),
    );
  }
}
