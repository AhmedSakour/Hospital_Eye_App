class AppointmentEntity {
  final String doctorName;
  final String contactNumber;
  final String status;
  final String date;

  AppointmentEntity(
      {required this.doctorName,
      required this.contactNumber,
      required this.status,
      required this.date});
}
