class ConsultationsEntity {
  final String? doctorName;
  final int? doctorId;
  final int? patientId;
  final String? consultationDate;
  final int? consultationId;
  final String? diagnosis;
  final bool isRated;
  final String? doctorNotes;

  ConsultationsEntity(
      {required this.doctorName,
      required this.doctorId,
      required this.patientId,
      required this.doctorNotes,
      required this.consultationDate,
      required this.consultationId,
      required this.diagnosis,
      required this.isRated});
}
