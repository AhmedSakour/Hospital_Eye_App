import 'package:flutter/material.dart';
import 'package:hospital_app/core/themes/app_colors.dart';
import 'package:hospital_app/core/themes/app_styles.dart';
import 'package:hospital_app/features/medicalRecords/domain/entity/medical_record_entity.dart';
import 'package:hospital_app/features/medicalRecords/presentation/views/widgets/attachment_section.dart';

class MedicalRecordCard extends StatelessWidget {
  final MedicalRecordEntity medicalRecordEntity;
  const MedicalRecordCard({super.key, required this.medicalRecordEntity});

  @override
  Widget build(BuildContext context) {
    final fullAttachmentUrl = medicalRecordEntity.attachmentUrl != null &&
            medicalRecordEntity.attachmentUrl!.isNotEmpty
        ? "${medicalRecordEntity.attachmentUrl}".trim()
        : null;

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
                const Icon(Icons.description_outlined,
                    color: AppColors.blueColor, size: 24),
                const SizedBox(width: 8),
                Expanded(
                  child: Text("نوع السجل: ${medicalRecordEntity.recordType}",
                      style: AppStyles.bold17
                          .copyWith(color: AppColors.blackColor)),
                ),
              ],
            ),
            const Divider(height: 20, thickness: 1),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.notes, color: AppColors.blackColor, size: 20),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    "التفاصيل: ${medicalRecordEntity.recordDetails}",
                    style:
                        AppStyles.regular15.copyWith(color: AppColors.darkGrey),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (fullAttachmentUrl != null)
              AttachmentSection(fullAttachmentUrl: fullAttachmentUrl)
            else
              Row(
                children: [
                  const Icon(Icons.image_not_supported_outlined,
                      color: AppColors.blackColor, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    "لا يوجد مرفق متاح.",
                    style: TextStyle(color: AppColors.darkGrey),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
