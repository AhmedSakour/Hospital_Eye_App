import 'package:flutter/material.dart';
import 'package:hospital_app/core/themes/app_colors.dart';
import 'package:hospital_app/features/newOnlineConsultation/presentation/manager/new_online_consultation_cubit/newonlineconsultation_cubit.dart';

class QuestionTextField extends StatelessWidget {
  final NewOnlineConsultationCubit cubit;

  const QuestionTextField({super.key, required this.cubit});

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        labelText: "سؤالك...",
        hintText: "صف مشكلتك أو استفسارك بالتفصيل",
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.blueColor, width: 2),
        ),
        filled: true,
        fillColor: AppColors.whiteColor.withOpacity(0.9),
        alignLabelWithHint: true,
      ),
      onChanged: (value) {
        cubit.setQuestion(value);
      },
      maxLines: 6,
      minLines: 3,
      keyboardType: TextInputType.multiline,
    );
  }
}
