class MedicationSchedulesEntity {
  final String medicationName;
  final String dosage;
  final String frequency;
  final String timings;
  final String startDate;
  final String endDate;
  final String instructions;
  final bool isActive;

  MedicationSchedulesEntity(
      {required this.medicationName,
      required this.dosage,
      required this.frequency,
      required this.timings,
      required this.startDate,
      required this.endDate,
      required this.instructions,
      required this.isActive});
}
