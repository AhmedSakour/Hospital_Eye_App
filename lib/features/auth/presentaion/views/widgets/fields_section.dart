import 'package:flutter/material.dart';
import 'package:hospital_app/core/themes/app_colors.dart';
import 'package:hospital_app/features/auth/presentaion/views/widgets/custom_text_form_field.dart';
import 'package:hospital_app/features/auth/presentaion/views/widgets/login_view_body.dart';

class FieldsSection extends StatelessWidget {
  const FieldsSection({
    super.key,
    required this.widget,
  });

  final LoginViewBody widget;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomTextFormField(
          validator: (value) =>
              value == null || value.isEmpty ? "يرجى إدخال اسم المستخدم" : null,
          controller: widget.userController,
          prefixIcon: const Icon(Icons.person, color: AppColors.blueColor),
          labelText: 'اسم المستخدم',
          hintText: 'أدخل اسم المستخدم الخاص بك',
        ),
        const SizedBox(height: 25),
        CustomTextFormField(
          controller: widget.passController,
          labelText: "كلمة المرور",
          hintText: "أدخل كلمة المرور الخاصة بك",
          isObscure: widget.isObscure,
          validator: (value) =>
              value == null || value.isEmpty ? "يرجى إدخال كلمة المرور" : null,
          onToggleObscure: widget.onToggleObscure,
          prefixIcon: const Icon(Icons.lock, color: AppColors.blueColor),
          suffixIcon: IconButton(
            icon: Icon(
              widget.isObscure ? Icons.visibility_off : Icons.visibility,
              color: AppColors.greyColor,
            ),
            onPressed: widget.onToggleObscure,
          ),
        ),
      ],
    );
  }
}
