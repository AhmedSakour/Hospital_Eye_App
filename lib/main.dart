import 'package:email_otp/email_otp.dart';
import 'package:flutter/material.dart';
import 'package:hospital_app/core/constants/app_routes.dart';
import 'package:hospital_app/core/themes/app_themes.dart';
import 'package:hospital_app/core/utils/notification_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  NotificationService.init();
  EmailOTP.config(
    appName: 'MedSync',
    otpType: OTPType.numeric,
    expiry: 60000,
    emailTheme: EmailTheme.v2,
    appEmail: 'medsync77@gmail.com',
    otpLength: 5,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme(context),
      initialRoute: AppRoutes.login,
      onGenerateRoute: AppRoutes.generateRoute,
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: child!,
        );
      },
    );
  }
}
