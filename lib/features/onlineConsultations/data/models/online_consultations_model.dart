import 'package:hospital_app/features/onlineConsultations/domain/entities/online_consultations_entity.dart';

class OnlineConsultationsModel {
  final String? questionText;
  final String? questionDate;
  final String? answerText;
  final String? answerDate;
  final String? status;

  OnlineConsultationsModel({
    required this.questionText,
    required this.questionDate,
    required this.answerText,
    required this.answerDate,
    required this.status,
  });

  factory OnlineConsultationsModel.fromJson(Map<String, dynamic> json) {
    return OnlineConsultationsModel(
      questionText: json['questionText'] ?? 'لا يوجد سؤال',
      questionDate: json['questionDate'] ?? '',
      answerText: json['answerText'] ?? 'لم يتم الرد بعد',
      answerDate: json['answerDate'] ?? '',
      status: json['status'] ?? 'غير محدد',
    );
  }

  OnlineconsultationsEntity toEntity() => OnlineconsultationsEntity(
        questionText: questionText,
        questionDate: questionDate,
        answerText: answerText,
        answerDate: answerDate,
        status: status,
      );
}
