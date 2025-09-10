import 'package:flutter/material.dart';
import 'package:hospital_app/core/themes/app_colors.dart';
import 'package:hospital_app/core/widgets/custom_button.dart';
import 'package:hospital_app/features/newOnlineConsultation/presentation/manager/new_online_consultation_cubit/newonlineconsultation_cubit.dart';
import 'package:hospital_app/features/newOnlineConsultation/presentation/manager/new_online_consultation_cubit/newonlineconsultation_state.dart';

class SubmitButton extends StatelessWidget {
  final NewOnlineConsultationState state;
  final NewOnlineConsultationCubit cubit;
  final String question;

  const SubmitButton({
    super.key,
    required this.state,
    required this.cubit,
    required this.question,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: CustomButton(
          isLoading: state is NewOnlineConsultationSubmitting,
          onTap: state is NewOnlineConsultationSubmitting
              ? null
              : () => cubit.submitConsultation(question),
          title: ' إرسال الاستشارة',
          backgroundColor: AppColors.blueColor),
    );
  }
}
