class ConsultationsRatingEntity {
  final int? consultationId;
  final int? patientId;
  final int? ratingStars;
  final int? doctorId;
  final String? comment;

  ConsultationsRatingEntity(
      {required this.comment,
      required this.doctorId,
      required this.consultationId,
      required this.patientId,
      required this.ratingStars});
}
