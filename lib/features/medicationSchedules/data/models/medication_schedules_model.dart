import 'package:hospital_app/features/medicationSchedules/domain/entities/medication_schedules_entity.dart';

class MedicationSchedulesModel {
  final String medicationName;
  final String dosage;
  final String frequency;
  final String timings;
  final String startDate;
  final String endDate;
  final String instructions;
  final bool isActive;

  MedicationSchedulesModel(
      {required this.medicationName,
      required this.dosage,
      required this.frequency,
      required this.timings,
      required this.startDate,
      required this.endDate,
      required this.instructions,
      required this.isActive});

  factory MedicationSchedulesModel.fromJson(Map<String, dynamic> json) {
    return MedicationSchedulesModel(
      medicationName: json['medicationName'] ?? 'غير معروف',
      dosage: json['dosage'] ?? 'غير محدد',
      frequency: json['frequency'] ?? 'غير محدد',
      timings: json['timings'] ?? 'غير محدد',
      startDate: json['startDate'] ?? '',
      endDate: json['endDate'] ?? '',
      instructions: json['instructions'] ?? 'لا توجد تعليمات',
      isActive: json['isActive'] == 1,
    );
  }

  MedicationSchedulesEntity toEntity() => MedicationSchedulesEntity(
        dosage: dosage,
        endDate: endDate,
        frequency: frequency,
        instructions: instructions,
        isActive: isActive,
        medicationName: medicationName,
        startDate: startDate,
        timings: timings,
      );
}
