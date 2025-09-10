import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_app/core/utils/get_custom_box_decoration.dart';
import 'package:hospital_app/core/widgets/custom_empty_view.dart';
import 'package:hospital_app/core/widgets/custom_error_view.dart';
import 'package:hospital_app/core/widgets/custom_loading_view.dart';
import 'package:hospital_app/features/appointments/presentation/manager/appointments_cubit/appointments_cubit.dart';
import 'package:hospital_app/features/appointments/presentation/manager/appointments_cubit/appointments_state.dart';
import 'package:hospital_app/features/appointments/presentation/views/widgets/appointment_card.dart';

class AppointmentsBody extends StatelessWidget {
  const AppointmentsBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: getCustomBoxDecoration(),
      child: BlocBuilder<AppointmentsCubit, AppointmentsState>(
        builder: (context, state) {
          if (state is AppointmentsLoading) {
            return const CustomLoadingView(
              height: 100,
            );
          }
          if (state is AppointmentsError) {
            return CustomErrorView(
              message: state.message,
              onPressed: () {
                context.read<AppointmentsCubit>().fetchAppointments();
              },
            );
          }
          if (state is AppointmentsEmpty) {
            return const CustomEmptyView(
              message: 'لا توجد مواعيد حاليًا.',
            );
          }
          if (state is AppointmentsLoaded) {
            return ListView.builder(
              itemCount: state.appointments.length,
              itemBuilder: (context, index) =>
                  AppointmentCard(appointment: state.appointments[index]),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
