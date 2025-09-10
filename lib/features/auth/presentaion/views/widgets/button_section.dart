import 'package:flutter/material.dart';
import 'package:hospital_app/core/constants/app_routes.dart';
import 'package:hospital_app/core/constants/globalss.dart' as globalss;
import 'package:hospital_app/core/themes/app_colors.dart';
import 'package:hospital_app/core/themes/app_styles.dart';
import 'package:hospital_app/core/widgets/custom_button.dart';
import 'package:hospital_app/features/auth/presentaion/views/widgets/login_view_body.dart';
import 'package:hospital_app/features/chatWebView/presentation/views/chat_web_view.dart';

class ButtonSection extends StatelessWidget {
  const ButtonSection({
    super.key,
    required this.widget,
  });

  final LoginViewBody widget;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: TextButton(
            onPressed: () {
              Navigator.pushReplacementNamed(context, AppRoutes.resetPassword);
            },
            child: Text("نسيت كلمة المرور؟", style: AppStyles.regular15),
          ),
        ),
        const SizedBox(height: 25),
        CustomButton(
          backgroundColor: AppColors.blueColor,
          title: "تسجيل الدخول",
          isLoading: widget.isLoading,
          onTap: widget.onLogin,
        ),
        const SizedBox(height: 15),
        CustomButton(
          border: Border.all(color: AppColors.blackColor),
          backgroundColor: AppColors.whiteColor,
          textStyle: AppStyles.bold17.copyWith(color: AppColors.blueColor),
          title: "المساعد الذكي",
          onTap: () {
            Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      ChatWebView(url: '${globalss.baseurl}home/chat'),
                ));
          },
        ),
      ],
    );
  }
}
