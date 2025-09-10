import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_app/core/constants/app_routes.dart';
import 'package:hospital_app/core/models/modal_bottom_sheet_model.dart';
import 'package:hospital_app/core/themes/app_colors.dart';
import 'package:hospital_app/core/themes/app_styles.dart';
import 'package:hospital_app/core/utils/get_custom_box_decoration.dart';
import 'package:hospital_app/core/widgets/custom_empty_view.dart';
import 'package:hospital_app/core/widgets/custom_error_view.dart';
import 'package:hospital_app/core/widgets/show_custom_modal_bottom_sheet.dart';
import 'package:hospital_app/features/doctors/domain/entity/doctor_entity.dart';
import 'package:hospital_app/features/newOnlineConsultation/presentation/manager/new_online_consultation_cubit/newonlineconsultation_cubit.dart';
import 'package:hospital_app/features/newOnlineConsultation/presentation/manager/new_online_consultation_cubit/newonlineconsultation_state.dart';
import 'package:hospital_app/features/newOnlineConsultation/presentation/views/widgets/doctor_dropdown.dart';
import 'package:hospital_app/features/newOnlineConsultation/presentation/views/widgets/question_text_field.dart';
import 'package:hospital_app/features/newOnlineConsultation/presentation/views/widgets/submit_button.dart';

class NewOnlineConsultationBody extends StatefulWidget {
  const NewOnlineConsultationBody({super.key});

  @override
  State<NewOnlineConsultationBody> createState() =>
      _NewOnlineConsultationBodyState();
}

class _NewOnlineConsultationBodyState extends State<NewOnlineConsultationBody> {
  final TextEditingController _questionController = TextEditingController();

  @override
  void dispose() {
    _questionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<NewOnlineConsultationCubit>();

    return BlocConsumer<NewOnlineConsultationCubit, NewOnlineConsultationState>(
      listener: (context, state) {
        if (state is NewOnlineConsultationSubmissionSuccess) {
          showCustomModalBottomSheet(
            context,
            ModalBottomSheetModel(
              onTap: () {
                Navigator.pushReplacementNamed(context, AppRoutes.home);
              },
              title: "نجاح",
              backgroundColorIcon: AppColors.greenColor,
              descritpion: "تم إرسال استشارتك بنجاح.",
              icon: Icons.check,
            ),
          );
        } else if (state is NewOnlineConsultationSubmissionError) {
          showCustomModalBottomSheet(
            context,
            ModalBottomSheetModel(
              onTap: () {
                Navigator.pop(context);
              },
              title: "خطأ",
              backgroundColorIcon: AppColors.redColor,
              descritpion: state.message,
              icon: Icons.error,
            ),
          );
        }
      },
      builder: (context, state) {
        Widget? child;

        if (state is NewOnlineConsultationLoading) {
          child = const Center(
            child: CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
            ),
          );
        } else if (state is NewOnlineConsultationError) {
          child = CustomErrorView(
            message: state.message,
            onPressed: () {
              cubit.fetchDoctors();
            },
          );
        } else {
          List<DoctorEntity> doctors = [];
          if (state is NewOnlineConsultationLoaded) {
            if (state.doctors.isEmpty) {
              child = const CustomEmptyView(
                message: "لا يوجد أطباء متاحون حاليًا.",
              );
            } else {
              doctors = state.doctors;
            }
          }

          child ??= SingleChildScrollView(
            padding: const EdgeInsets.all(0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("اكتب سؤالك للطبيب:", style: AppStyles.semiBold17),
                const SizedBox(height: 12),
                QuestionTextField(cubit: cubit),
                const SizedBox(height: 25),
                DoctorDropDownSection(doctors: doctors, cubit: cubit),
                const SizedBox(height: 30),
                Center(
                  child: SubmitButton(
                    cubit: cubit,
                    question: _questionController.text,
                    state: state,
                  ),
                ),
              ],
            ),
          );
        }

        return Container(
          padding: const EdgeInsets.all(20),
          decoration: getCustomBoxDecoration(),
          height: double.infinity,
          child: child,
        );
      },
    );
  }
}
