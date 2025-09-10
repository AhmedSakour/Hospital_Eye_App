import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_app/core/constants/app_routes.dart';
import 'package:hospital_app/core/themes/app_colors.dart';
import 'package:hospital_app/core/themes/app_styles.dart';
import 'package:hospital_app/core/widgets/custom_button.dart';
import 'package:hospital_app/features/auth/presentaion/manager/reset_password_cubit/reset_password_cubit.dart';
import 'package:hospital_app/features/auth/presentaion/views/widgets/reset_password_textformfield_section.dart';

class ResetPasswordViewBody extends StatefulWidget {
  const ResetPasswordViewBody({super.key});

  @override
  State<ResetPasswordViewBody> createState() => _ResetPasswordViewBodyState();
}

class _ResetPasswordViewBodyState extends State<ResetPasswordViewBody> {
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final resetcubit = BlocProvider.of<ResetPasswordCubit>(context);
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 66),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('نسيت كلمة المرور؟',
                  style: AppStyles.regular20
                      .copyWith(color: AppColors.blackColor)),
              const SizedBox(height: 14),
              Text(
                "أدخل بريدك الإلكتروني وسنرسل لك رمز التأكيد",
                style: AppStyles.regular20.copyWith(color: AppColors.greyColor),
              ),
              const SizedBox(height: 20),
              const ResetPasswordTextformfieldSection(),
              const SizedBox(height: 32),
              CustomButton(
                backgroundColor: AppColors.blueColor,
                title: "إعادة تعيين كلمة المرور",
                onTap: () {
                  if (formKey.currentState!.validate()) {
                    Navigator.pushNamed(context, AppRoutes.verificationCode,
                        arguments: resetcubit.email);
                    resetcubit.sendOTP();
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
