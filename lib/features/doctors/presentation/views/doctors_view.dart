import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_app/core/widgets/custom_app_bar.dart';
import 'package:hospital_app/features/doctors/data/repos_impl/doctors_repos_impl.dart';
import 'package:hospital_app/features/doctors/presentation/manager/doctors_cubit/doctors_cubit.dart';
import 'package:hospital_app/features/doctors/presentation/views/widgets/doctors_body.dart';

class DoctorsView extends StatelessWidget {
  const DoctorsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => DoctorsCubit(DoctorsReposImpl())..fetchDoctors(),
      child: const Scaffold(
        appBar: CustomAppBar(title: 'الأطباء'),
        body: DoctorsBody(),
      ),
    );
  }
}
