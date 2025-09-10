import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_app/core/widgets/custom_app_bar.dart';
import 'package:hospital_app/features/bookAppointment/data/repos_impl/book_appointment_repo_impl.dart';
import 'package:hospital_app/features/bookAppointment/presentation/manager/book_appointment_cubit/bookappointment_cubit.dart';
import 'package:hospital_app/features/bookAppointment/presentation/views/widgets/book_appointment_body.dart';
import 'package:hospital_app/features/doctors/data/repos_impl/doctors_repos_impl.dart';

class BookAppointmentView extends StatelessWidget {
  const BookAppointmentView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          BookAppointmentCubit(BookAppointmentRepoImpl(), DoctorsReposImpl())
            ..fetchDoctors(),
      child: const Scaffold(
        appBar: CustomAppBar(title: 'حجز موعد جديد'),
        body: BookAppointmentBody(),
      ),
    );
  }
}
