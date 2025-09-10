class DoctorEntity {
  final String doctorId;
  final String fullName;
  final String specialization;
  final String contactNumber;
  final double doctorRating;

  DoctorEntity(
      {required this.fullName,
      required this.doctorRating,
      required this.doctorId,
      required this.specialization,
      required this.contactNumber});
}
