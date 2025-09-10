import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:hospital_app/core/constants/globalss.dart' as global;
import 'package:hospital_app/core/themes/app_colors.dart';
import 'package:hospital_app/core/themes/app_styles.dart';
import 'package:hospital_app/features/bookAppointment/presentation/manager/book_appointment_cubit/bookappointment_cubit.dart';
import 'package:hospital_app/features/doctors/domain/entity/doctor_entity.dart';

class DoctorSelectionSection extends StatefulWidget {
  final List<DoctorEntity> doctors;
  final BookAppointmentCubit cubit;

  const DoctorSelectionSection({
    super.key,
    required this.doctors,
    required this.cubit,
  });

  @override
  State<DoctorSelectionSection> createState() => _DoctorSelectionSectionState();
}

class _DoctorSelectionSectionState extends State<DoctorSelectionSection> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("اختر الطبيب:", // Choose a doctor:
            style: AppStyles.semiBold17),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
          decoration: BoxDecoration(
            color: AppColors.whiteColor.withOpacity(0.9),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.lightSky),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              isExpanded: true,
              hint: const Text("اختر طبيباً",
                  style: TextStyle(color: AppColors.greyColor)),
              value: widget.cubit.bookAppointmentEntity?.doctorId?.toString(),
              icon:
                  const Icon(Icons.arrow_drop_down, color: AppColors.blueColor),
              iconSize: 30,
              elevation: 16,
              style: AppStyles.regular18,
              onChanged: (String? newValue) {
                log(newValue.toString());
                log(global.patientId);
                for (var element in widget.doctors) {
                  if (element.doctorId == newValue) {
                    widget.cubit
                        .setSelectedDoctorId(newValue, element.fullName);
                  }
                }
              },
              items: widget.doctors.map<DropdownMenuItem<String>>((doctor) {
                return DropdownMenuItem<String>(
                  value: doctor.doctorId.toString(),
                  child: Text(doctor.fullName),
                );
              }).toList(),
            ),
          ),
        ),
      ],
    );
  }
}
