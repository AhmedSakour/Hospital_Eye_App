import 'package:flutter/material.dart';
import 'package:hospital_app/core/themes/app_colors.dart';
import 'package:hospital_app/core/themes/app_styles.dart';
import 'package:hospital_app/features/doctors/domain/entity/doctor_entity.dart';
import 'package:hospital_app/features/newOnlineConsultation/presentation/manager/new_online_consultation_cubit/newonlineconsultation_cubit.dart';

class DoctorDropDownSection extends StatefulWidget {
  final List<DoctorEntity> doctors;
  final NewOnlineConsultationCubit cubit;

  const DoctorDropDownSection({
    super.key,
    required this.doctors,
    required this.cubit,
  });

  @override
  State<DoctorDropDownSection> createState() => _DoctorSelectionSectionState();
}

class _DoctorSelectionSectionState extends State<DoctorDropDownSection> {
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
              value: widget.cubit.newOnlineConsultationEntity?.doctorId,
              icon:
                  const Icon(Icons.arrow_drop_down, color: AppColors.blueColor),
              iconSize: 30,
              elevation: 16,
              style: AppStyles.regular18,
              onChanged: (String? newValue) {
                widget.cubit.setSelectDoctor(newValue);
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
