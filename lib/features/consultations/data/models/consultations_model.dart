import 'package:hospital_app/features/consultations/domain/entities/consultations_entity.dart';

class ConsultationsModel {
  final String? doctorName;
  final int? doctorId;
  final int? patientId;
  final String? consultationDate;
  final int? consultationId;
  final String? diagnosis;
  final bool isRated;
  final String? doctorNotes;

  ConsultationsModel({
    required this.doctorId,
    required this.consultationId,
    required this.patientId,
    required this.consultationDate,
    required this.diagnosis,
    required this.doctorName,
    required this.doctorNotes,
    required this.isRated,
  });

  factory ConsultationsModel.fromJson(Map<String, dynamic> json) {
    return ConsultationsModel(
      consultationId: json['consultationId'],
      doctorId: json['doctorId'],
      patientId: json['patientId'],
      doctorName: json['doctor'] ?? 'غير معروف',
      consultationDate: json['consultationDate'] ?? '',
      diagnosis: json['diagnosis'] ?? 'لا يوجد تشخيص',
      isRated: json['isRated'],
      doctorNotes: json['doctorNotes'] ?? 'لا توجد ملاحظات',
    );
  }

  ConsultationsEntity toEntity() => ConsultationsEntity(
        consultationId: consultationId,
        doctorId: doctorId,
        patientId: patientId,
        doctorName: doctorName,
        consultationDate: consultationDate,
        diagnosis: diagnosis,
        doctorNotes: doctorNotes,
        isRated: isRated,
      );
}
