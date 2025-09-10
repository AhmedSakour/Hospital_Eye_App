import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_app/core/themes/app_colors.dart';
import 'package:hospital_app/features/auth/presentaion/manager/reset_password_cubit/reset_password_cubit.dart';
import 'package:hospital_app/features/auth/presentaion/views/widgets/custom_text_form_field.dart';

class ResetPasswordTextformfieldSection extends StatefulWidget {
  const ResetPasswordTextformfieldSection({super.key});

  @override
  State<ResetPasswordTextformfieldSection> createState() =>
      _ResetPasswordTextformfieldSectionState();
}

class _ResetPasswordTextformfieldSectionState
    extends State<ResetPasswordTextformfieldSection> {
  TextEditingController emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomTextFormField(
          onChanged: (value) {
            BlocProvider.of<ResetPasswordCubit>(context).email = value;
            setState(() {});
          },
          validator: (value) =>
              value == null || value.isEmpty ? "يرجى إدخال الايميل" : null,
          controller: emailController,
          prefixIcon: const Icon(Icons.person, color: AppColors.blueColor),
          labelText: 'الايميل',
          hintText: 'أدخل الايميل الخاص بك',
        ),
      ],
    );
  }
}
