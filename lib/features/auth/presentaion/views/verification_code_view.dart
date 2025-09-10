import 'package:flutter/material.dart';
import 'package:hospital_app/core/widgets/custom_app_bar.dart';
import 'package:hospital_app/features/auth/presentaion/views/widgets/verification_code_view_body.dart';

class VerificationCodeView extends StatelessWidget {
  const VerificationCodeView({super.key});

  @override
  Widget build(BuildContext context) {
    String email = ModalRoute.settingsOf(context)!.arguments as String;
    return Scaffold(
      appBar: const CustomAppBar(title: 'إعادة كلمة المرور'),
      body: VerificationCodeViewBody(
        email: email,
      ),
    );
  }
}
