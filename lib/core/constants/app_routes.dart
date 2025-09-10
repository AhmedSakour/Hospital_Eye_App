import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_app/core/constants/globalss.dart' as globalss;
import 'package:hospital_app/features/appointments/presentation/views/appointments_view.dart';
import 'package:hospital_app/features/auth/data/repos_impl/auth_repos_impl.dart';
import 'package:hospital_app/features/auth/presentaion/manager/reset_password_cubit/reset_password_cubit.dart';
import 'package:hospital_app/features/auth/presentaion/views/create_new_password_view.dart';
import 'package:hospital_app/features/auth/presentaion/views/login_view.dart';
import 'package:hospital_app/features/auth/presentaion/views/reset_password_view.dart';
import 'package:hospital_app/features/auth/presentaion/views/verification_code_view.dart';
import 'package:hospital_app/features/bookAppointment/presentation/views/book_appointment_view.dart';
import 'package:hospital_app/features/chatWebView/presentation/views/chat_web_view.dart';
import 'package:hospital_app/features/consultations/presentation/views/consultations_view.dart';
import 'package:hospital_app/features/doctors/presentation/views/doctors_view.dart';
import 'package:hospital_app/features/home/presentaion/views/home_view.dart';
import 'package:hospital_app/features/invoices/presentation/views/invoices_view.dart';
import 'package:hospital_app/features/medicalRecords/presentation/views/medical_records_view.dart';
import 'package:hospital_app/features/medicationSchedules/presentation/views/medication_schedules_view.dart';
import 'package:hospital_app/features/newOnlineConsultation/presentation/views/new_online_consultation_view.dart';
import 'package:hospital_app/features/onlineConsultations/presentation/views/online_consultations_view.dart';
import 'package:hospital_app/features/patient_info/presentaion/views/patient_info_view.dart';

class AppRoutes {
  static const String login = '/';
  static const String home = '/home';
  static const String patientInfo = '/patientInfo';
  static const String doctors = '/doctors';
  static const String appointments = '/appointments';
  static const String consultations = '/consultations';
  static const String medicalRecords = '/medicalRecords';
  static const String medicationSchedules = '/medicationSchedules';
  static const String onlineConsultation = '/onlineConsultation';
  static const String invoices = '/invoices';
  static const String newOnlineConsultation = '/newOnlineConsultation';
  static const String bookAppointment = '/bookAppointment';
  static const String chatWebView = '/chatWebView';
  static const String resetPassword = '/resetPassword';
  static const String verificationCode = '/verification';
  static const String createNewPassword = '/createNewPassword';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case login:
        return MaterialPageRoute(builder: (_) => const LoginView());
      case home:
        return MaterialPageRoute(builder: (_) => const HomeView());
      case patientInfo:
        return MaterialPageRoute(builder: (_) => const PatientInfoView());
      case doctors:
        return MaterialPageRoute(builder: (_) => const DoctorsView());
      case appointments:
        return MaterialPageRoute(builder: (_) => const AppointmentsView());
      case consultations:
        return MaterialPageRoute(builder: (_) => const ConsultationsView());
      case medicalRecords:
        return MaterialPageRoute(builder: (_) => const MedicalRecordsView());
      case medicationSchedules:
        return MaterialPageRoute(
            builder: (_) => const MedicationSchedulesView());
      case onlineConsultation:
        return MaterialPageRoute(
            builder: (_) => const OnlineConsultationsView());
      case invoices:
        return MaterialPageRoute(builder: (_) => const InvoicesView());
      case newOnlineConsultation:
        return MaterialPageRoute(
            builder: (_) => const NewOnlineConsultationView());
      case bookAppointment:
        return MaterialPageRoute(builder: (_) => const BookAppointmentView());
      case chatWebView:
        return MaterialPageRoute(
          builder: (_) => ChatWebView(url: '${globalss.baseurl}home/chat'),
        );
      case resetPassword:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => ResetPasswordCubit(AuthReposImpl()),
            child: const ResetPasswordView(),
          ),
        );
      case verificationCode:
        return MaterialPageRoute(
            builder: (_) => BlocProvider(
                  create: (context) => ResetPasswordCubit(AuthReposImpl()),
                  child: const VerificationCodeView(),
                ),
            settings: settings);
      case createNewPassword:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => ResetPasswordCubit(AuthReposImpl()),
            child: const CreateNewPasswordView(),
          ),
        );

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
        );
    }
  }
}
