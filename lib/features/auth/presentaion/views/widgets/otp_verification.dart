import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_app/core/themes/app_colors.dart';
import 'package:hospital_app/core/themes/app_styles.dart';
import 'package:hospital_app/core/widgets/custom_snack_bar.dart';
import 'package:hospital_app/features/auth/presentaion/manager/reset_password_cubit/reset_password_cubit.dart';
import 'package:pinput/pinput.dart';

class OtpVerification extends StatefulWidget {
  const OtpVerification({
    super.key,
  });

  @override
  State<OtpVerification> createState() => _OtpVerificationState();
}

class _OtpVerificationState extends State<OtpVerification> {
  final formKey = GlobalKey<FormState>();
  final TextEditingController otpController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final resetCubit = BlocProvider.of<ResetPasswordCubit>(context);
    return Pinput(
      controller: otpController,
      length: 5,
      autofocus: true,
      defaultPinTheme: PinTheme(
        width: 60,
        height: 60,
        textStyle: AppStyles.regular20.copyWith(color: AppColors.blackColor),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.greyColor),
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      focusedPinTheme: PinTheme(
        width: 60,
        height: 60,
        textStyle: AppStyles.regular20.copyWith(color: AppColors.blackColor),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.primaryLightColor, width: 2),
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      showCursor: true,
      onCompleted: (value) {
        resetCubit.code = value;
      },
      validator: (value) {
        if (value == null || value.length < 5) {
          CustomSnackBar.show(context, message: 'كود فارغ');
          return 'كود فارغ';
        } else {
          if (resetCubit.isExpiredOTP()) {
            CustomSnackBar.show(context, message: "انتهت صلاحية الكود");
            return "انتهت صلاحية الكود";
          } else if (!resetCubit.verifyOTP()) {
            CustomSnackBar.show(
              context,
              message: "رمز خاطئ",
            );
            return "رمز خاطئ";
          }
        }
        return null;
      },
    );
  }
}
