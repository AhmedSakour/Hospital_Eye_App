import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_app/core/constants/app_routes.dart';
import 'package:hospital_app/core/themes/app_colors.dart';
import 'package:hospital_app/core/themes/app_styles.dart';
import 'package:hospital_app/core/widgets/custom_button.dart';
import 'package:hospital_app/features/auth/presentaion/manager/reset_password_cubit/reset_password_cubit.dart';
import 'package:hospital_app/features/auth/presentaion/views/widgets/label_section.dart';
import 'package:hospital_app/features/auth/presentaion/views/widgets/otp_verification.dart';

class VerificationCodeViewBody extends StatefulWidget {
  const VerificationCodeViewBody({
    super.key,
    required this.email,
  });
  final String email;
  @override
  State<VerificationCodeViewBody> createState() =>
      _VerificationCodeViewBodyState();
}

class _VerificationCodeViewBodyState extends State<VerificationCodeViewBody> {
  final formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    final resetCubit = BlocProvider.of<ResetPasswordCubit>(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 33),
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "أدخل رمز التحقق",
              style: AppStyles.regular20.copyWith(color: AppColors.blackColor),
            ),
            const SizedBox(height: 14),
            Text(
              "أدخل الرمز الذي أرسلناه إلى بريدك الإلكتروني info***@gmail.com",
              style: AppStyles.bold17,
            ),
            const SizedBox(height: 20),
            const OtpVerification(),
            const SizedBox(height: 32),
            CustomButton(
                backgroundColor: AppColors.blueColor,
                title: 'تحقق',
                onTap: () {
                  if (formKey.currentState!.validate()) {
                    Navigator.pushReplacementNamed(
                        context, AppRoutes.createNewPassword);
                  }
                }),
            const SizedBox(height: 20),
            LabelSection(
              question: "لم تستلم الرمز؟",
              option: "إعادة الإرسال",
              onTap: () {
                resetCubit.email = widget.email;
                resetCubit.sendOTP();
              },
            )
          ],
        ),
      ),
    );
  }
}
