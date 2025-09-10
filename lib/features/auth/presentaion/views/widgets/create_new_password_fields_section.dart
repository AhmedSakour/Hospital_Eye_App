import 'package:flutter/material.dart';
import 'package:hospital_app/core/themes/app_colors.dart';
import 'package:hospital_app/features/auth/presentaion/manager/reset_password_cubit/reset_password_cubit.dart';
import 'package:hospital_app/features/auth/presentaion/views/widgets/custom_text_form_field.dart';

class CreateNewPasswordFieldsSection extends StatefulWidget {
  const CreateNewPasswordFieldsSection({super.key, required this.cubit});
  final ResetPasswordCubit cubit;
  @override
  State<CreateNewPasswordFieldsSection> createState() =>
      _CreateNewPasswordFieldsSectionState();
}

class _CreateNewPasswordFieldsSectionState
    extends State<CreateNewPasswordFieldsSection> {
  void togglePasswordVisibility() {
    isObscure = !isObscure;
    setState(() {});
  }

  bool isObscure = false;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomTextFormField(
          onChanged: (value) {
            widget.cubit.setUserEmail(value);
          },
          validator: (value) =>
              value == null || value.isEmpty ? "يرجى إدخال الاسم" : null,
          prefixIcon: const Icon(Icons.person, color: AppColors.blueColor),
          labelText: 'اسم المستخدم',
          hintText: 'أدخل اسم المستخدم الخاص بك',
        ),
        const SizedBox(height: 25),
        CustomTextFormField(
          onChanged: (value) {
            widget.cubit.setUserPassword(value);
          },
          labelText: "كلمة المرور",
          hintText: "أدخل كلمة المرور الخاصة بك",
          isObscure: isObscure,
          validator: (value) =>
              value == null || value.isEmpty ? "يرجى إدخال كلمة المرور" : null,
          onToggleObscure: togglePasswordVisibility,
          prefixIcon: const Icon(Icons.lock, color: AppColors.blueColor),
          suffixIcon: IconButton(
            icon: Icon(
              isObscure ? Icons.visibility_off : Icons.visibility,
              color: AppColors.greyColor,
            ),
            onPressed: togglePasswordVisibility,
          ),
        ),
      ],
    );
  }
}
