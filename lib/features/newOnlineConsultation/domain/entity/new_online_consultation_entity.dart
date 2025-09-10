class NewOnlineConsultationEntity {
  final String? patientId;
  final String? doctorId;
  final String? questionText;

  NewOnlineConsultationEntity(
      {required this.patientId,
      required this.doctorId,
      required this.questionText});

  NewOnlineConsultationEntity copyWith({
    String? patientId,
    String? doctorId,
    String? questionText,
  }) {
    return NewOnlineConsultationEntity(
        doctorId: doctorId, questionText: questionText, patientId: patientId);
  }
}
