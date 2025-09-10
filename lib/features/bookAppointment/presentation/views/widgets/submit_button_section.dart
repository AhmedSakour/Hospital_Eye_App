import 'package:flutter/material.dart';
import 'package:hospital_app/core/themes/app_colors.dart';
import 'package:hospital_app/core/widgets/custom_button.dart';
import 'package:hospital_app/features/bookAppointment/presentation/manager/book_appointment_cubit/bookappointment_cubit.dart';
import 'package:hospital_app/features/bookAppointment/presentation/manager/book_appointment_cubit/bookappointment_state.dart';

class SubmitButtonSection extends StatelessWidget {
  final BookAppointmentState state;
  final BookAppointmentCubit cubit;
  final TextEditingController reasonController;

  const SubmitButtonSection({
    super.key,
    required this.state,
    required this.cubit,
    required this.reasonController,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: CustomButton(
          isLoading: state is BookAppointmentSubmitting,
          onTap: state is BookAppointmentSubmitting
              ? null
              : () async {
                  cubit.submitAppointment(
                      reasonForVisit: reasonController.text);
                },
          title: 'حجز الموعد',
          backgroundColor: AppColors.blueColor),
    );
  }
}
