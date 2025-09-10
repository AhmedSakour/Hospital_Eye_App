import 'package:flutter/material.dart';
import 'package:hospital_app/core/themes/app_colors.dart';
import 'package:hospital_app/core/themes/app_styles.dart';
import 'package:hospital_app/features/medicationSchedules/domain/entities/medication_schedules_entity.dart';

class MedicationScheduleCard extends StatelessWidget {
  final MedicationSchedulesEntity medicationSchedulesEntity;
  const MedicationScheduleCard(
      {super.key, required this.medicationSchedulesEntity});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.medication_outlined,
                    color: AppColors.blueColor, size: 24),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                      "الدواء: ${medicationSchedulesEntity.medicationName}",
                      style: AppStyles.bold17
                          .copyWith(color: AppColors.blackColor)),
                ),
              ],
            ),
            const Divider(height: 20, thickness: 1),
            Row(
              children: [
                const Icon(Icons.medical_information_outlined,
                    color: AppColors.blackColor, size: 20),
                const SizedBox(width: 8),
                Text("الجرعة: ${medicationSchedulesEntity.dosage}",
                    style: AppStyles.regular15
                        .copyWith(color: AppColors.blackColor)),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.repeat, color: AppColors.blackColor, size: 20),
                const SizedBox(width: 8),
                Text(
                  "التكرار: ${medicationSchedulesEntity.frequency}",
                  style:
                      AppStyles.regular15.copyWith(color: AppColors.blackColor),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.access_time,
                    color: AppColors.blackColor, size: 20),
                const SizedBox(width: 8),
                Text(
                  "الأوقات: ${medicationSchedulesEntity.timings}",
                  style:
                      AppStyles.regular15.copyWith(color: AppColors.blackColor),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.date_range,
                    color: AppColors.blackColor, size: 20),
                const SizedBox(width: 8),
                Text(
                  "تاريخ البدء: ${medicationSchedulesEntity.startDate}",
                  style:
                      AppStyles.regular15.copyWith(color: AppColors.blackColor),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.date_range,
                    color: AppColors.blackColor, size: 20),
                const SizedBox(width: 8),
                Text(
                  "تاريخ الانتهاء: ${medicationSchedulesEntity.endDate}",
                  style:
                      AppStyles.regular15.copyWith(color: AppColors.blackColor),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.info_outline,
                    color: AppColors.blackColor, size: 20),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    "التعليمات: ${medicationSchedulesEntity.instructions}",
                    style: AppStyles.regular15
                        .copyWith(color: AppColors.blackColor),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(Icons.circle,
                    size: 12,
                    color: medicationSchedulesEntity.isActive
                        ? AppColors.greenColor
                        : AppColors.redColor),
                const SizedBox(width: 8),
                Text(
                  medicationSchedulesEntity.isActive
                      ? "الحالة: نشط"
                      : "الحالة: غير نشط",
                  style: TextStyle(
                    fontSize: 16,
                    color: medicationSchedulesEntity.isActive
                        ? AppColors.greenColor
                        : AppColors.redColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
