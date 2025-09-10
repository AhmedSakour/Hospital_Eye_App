class OnlineconsultationsEntity {
  final String? questionText;
  final String? questionDate;
  final String? answerText;
  final String? answerDate;
  final String? status;

  OnlineconsultationsEntity(
      {required this.answerDate,
      required this.status,
      required this.questionDate,
      required this.answerText,
      required this.questionText});
}
