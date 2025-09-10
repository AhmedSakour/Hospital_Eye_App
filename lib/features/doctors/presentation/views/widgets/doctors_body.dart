import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_app/core/utils/get_custom_box_decoration.dart';
import 'package:hospital_app/core/widgets/custom_empty_view.dart';
import 'package:hospital_app/core/widgets/custom_error_view.dart';
import 'package:hospital_app/core/widgets/custom_loading_view.dart';
import 'package:hospital_app/features/doctors/presentation/manager/doctors_cubit/doctors_cubit.dart';
import 'package:hospital_app/features/doctors/presentation/manager/doctors_cubit/doctors_state.dart';
import 'package:hospital_app/features/doctors/presentation/views/widgets/doctor_card.dart';

class DoctorsBody extends StatelessWidget {
  const DoctorsBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: getCustomBoxDecoration(),
      child: BlocBuilder<DoctorsCubit, DoctorsState>(
        builder: (context, state) {
          if (state is DoctorsLoading) {
            return const CustomLoadingView(
              height: 100,
            );
          }
          if (state is DoctorsError) {
            return CustomErrorView(
              message: state.message,
              onPressed: () {
                context.read<DoctorsCubit>().fetchDoctors();
              },
            );
          }
          if (state is DoctorsEmpty) {
            return const CustomEmptyView(
              message: "لا توجد معلومات عن الأطباء حاليًا.",
            );
          }
          if (state is DoctorsLoaded) {
            return ListView.builder(
              itemCount: state.doctors.length,
              itemBuilder: (context, index) {
                return DoctorCard(doctorEntity: state.doctors[index]);
              },
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
