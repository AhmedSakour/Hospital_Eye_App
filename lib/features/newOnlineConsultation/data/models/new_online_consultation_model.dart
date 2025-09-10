import 'package:hospital_app/core/constants/globalss.dart' as globalss;
import 'package:hospital_app/features/newOnlineConsultation/domain/entity/new_online_consultation_entity.dart';

class NewOnlineConsultationModel {
  final String? patientId;
  final String? doctorId;
  final String? questionText;

  NewOnlineConsultationModel(
      {this.patientId, required this.doctorId, required this.questionText});

  factory NewOnlineConsultationModel.fromEntity(
      NewOnlineConsultationEntity entity) {
    return NewOnlineConsultationModel(
        patientId: entity.patientId,
        doctorId: entity.doctorId,
        questionText: entity.questionText);
  }

  Map<String, dynamic> toFormData() {
    return {
      'iduser': globalss.patientId,
      'iddoc': doctorId,
      'QuestionText': questionText,
    };
  }
}
