import 'package:hospital_app/features/medicalRecords/domain/entity/medical_record_entity.dart';

class MedicalRecordModel {
  final String recordType;
  final String recordDetails;
  final String? attachmentUrl;

  MedicalRecordModel(
      {required this.recordType,
      required this.recordDetails,
      required this.attachmentUrl});

  factory MedicalRecordModel.fromJson(Map<String, dynamic> json) {
    return MedicalRecordModel(
        recordType: json['recordType'] ?? 'غير محدد',
        recordDetails: json['recordDetails'] ?? 'لا توجد تفاصيل',
        attachmentUrl: json['attachmentUrl']);
  }

  MedicalRecordEntity toEntity() => MedicalRecordEntity(
        attachmentUrl: attachmentUrl,
        recordDetails: recordDetails,
        recordType: recordType,
      );
}
