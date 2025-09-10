class MedicalRecordEntity {
  final String recordType;
  final String recordDetails;
  final String? attachmentUrl;

  MedicalRecordEntity(
      {required this.recordType,
      required this.recordDetails,
      required this.attachmentUrl});
}
