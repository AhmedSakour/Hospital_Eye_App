import 'package:hospital_app/features/consultations/domain/entities/consultations_rating_entity.dart';

class ConsultationRatingModel {
  final int? consultationId;
  final int? patientId;
  final int? ratingStars;
  final int? doctorId;
  final String? comment;

  ConsultationRatingModel(
      {this.patientId,
      required this.doctorId,
      required this.comment,
      required this.consultationId,
      required this.ratingStars});

  factory ConsultationRatingModel.fromEntity(ConsultationsRatingEntity entity) {
    return ConsultationRatingModel(
        patientId: entity.patientId,
        doctorId: entity.doctorId,
        comment: entity.comment,
        consultationId: entity.consultationId,
        ratingStars: entity.ratingStars);
  }

  Map<String, dynamic> toRaw() {
    return {
      "patientId": patientId,
      "doctorId": doctorId,
      "ratingStars": ratingStars,
      "comment": "تقييم من الاستضافة المباشرة",
      "consultationId": consultationId
    };
  }
}
