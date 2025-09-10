import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_app/core/constants/app_routes.dart';
import 'package:hospital_app/core/models/modal_bottom_sheet_model.dart';
import 'package:hospital_app/core/themes/app_colors.dart';
import 'package:hospital_app/core/utils/get_custom_box_decoration.dart';
import 'package:hospital_app/core/widgets/custom_empty_view.dart';
import 'package:hospital_app/core/widgets/custom_error_view.dart';
import 'package:hospital_app/core/widgets/show_custom_modal_bottom_sheet.dart';
import 'package:hospital_app/features/bookAppointment/presentation/manager/book_appointment_cubit/bookappointment_cubit.dart';
import 'package:hospital_app/features/bookAppointment/presentation/manager/book_appointment_cubit/bookappointment_state.dart';
import 'package:hospital_app/features/bookAppointment/presentation/views/widgets/date_time_selection_section.dart';
import 'package:hospital_app/features/bookAppointment/presentation/views/widgets/doctor_selection_section.dart';
import 'package:hospital_app/features/bookAppointment/presentation/views/widgets/reason_for_visit_section.dart';
import 'package:hospital_app/features/bookAppointment/presentation/views/widgets/submit_button_section.dart';
import 'package:hospital_app/features/doctors/domain/entity/doctor_entity.dart';
import 'package:intl/intl.dart';

class BookAppointmentBody extends StatefulWidget {
  const BookAppointmentBody({super.key});

  @override
  State<BookAppointmentBody> createState() => _BookAppointmentBodyState();
}

class _BookAppointmentBodyState extends State<BookAppointmentBody> {
  final TextEditingController _reasonController = TextEditingController();

  @override
  void dispose() {
    _reasonController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<BookAppointmentCubit>();

    return BlocConsumer<BookAppointmentCubit, BookAppointmentState>(
      listener: (context, state) {
        if (state is BookAppointmentSubmissionSuccess) {
          showCustomModalBottomSheet(
              context,
              ModalBottomSheetModel(
                  onTap: () {
                    Navigator.pushReplacementNamed(context, AppRoutes.home);
                  },
                  title: 'نجاح',
                  backgroundColorIcon: AppColors.greenColor,
                  descritpion: state.message,
                  icon: Icons.check));
        } else if (state is BookAppointmentSubmissionError) {
          showCustomModalBottomSheet(
              context,
              ModalBottomSheetModel(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  title: 'خطأ',
                  backgroundColorIcon: AppColors.redColor,
                  descritpion: state.message,
                  icon: Icons.error));
        }
      },
      builder: (context, state) {
        Widget? child;

        if (state is BookAppointmentLoading) {
          child = const Center(
            child: CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
            ),
          );
        } else if (state is BookAppointmentError) {
          child = CustomErrorView(
            message: state.message,
            onPressed: () {
              cubit.fetchDoctors();
            },
          );
        } else {
          List<DoctorEntity> doctors = [];
          if (state is BookAppointmentLoaded) {
            if (state.doctors.isEmpty) {
              child = const CustomEmptyView(
                message: "لا يوجد أطباء متاحون حاليًا.",
              );
            } else {
              doctors = state.doctors;
            }
          } else if (cubit.state is BookAppointmentLoaded) {
            doctors = (cubit.state as BookAppointmentLoaded).doctors;
          }

          if (child == null) {
            String formattedSelectedDate =
                cubit.bookAppointmentEntity?.appointmentDate == null
                    ? 'لم يتم الاختيار'
                    : DateFormat('yyyy-MM-dd')
                        .format(cubit.bookAppointmentEntity!.appointmentDate!);
            String formattedSelectedTime =
                cubit.bookAppointmentEntity?.appointmentTime == null
                    ? 'لم يتم الاختيار'
                    : cubit.bookAppointmentEntity!.appointmentTime!
                        .format(context);

            child = SingleChildScrollView(
              padding: const EdgeInsets.all(0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DoctorSelectionSection(doctors: doctors, cubit: cubit),
                  const SizedBox(height: 25),
                  DateTimeSelectionSection(
                    cubit: cubit,
                    formattedSelectedDate: formattedSelectedDate,
                    formattedSelectedTime: formattedSelectedTime,
                  ),
                  const SizedBox(height: 25),
                  ReasonForVisitSection(controller: _reasonController),
                  const SizedBox(height: 30),
                  SubmitButtonSection(
                    state: state,
                    cubit: cubit,
                    reasonController: _reasonController,
                  ),
                ],
              ),
            );
          }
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
