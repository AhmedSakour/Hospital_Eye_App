import 'package:hospital_app/features/doctors/domain/entity/doctor_entity.dart';

class DoctorModel {
  final String doctorId;
  final String fullName;
  final String specialization;
  final String contactNumber;
  final int doctorRating;

  DoctorModel(
      {required this.fullName,
      required this.doctorRating,
      required this.doctorId,
      required this.specialization,
      required this.contactNumber});

  factory DoctorModel.fromJson(Map<String, dynamic> json) {
    return DoctorModel(
      doctorRating: json['starRating'],
      doctorId: json['doctorId'].toString(),
      fullName: json['fullname'] ?? 'غير معروف',
      specialization: json['specialization'] ?? 'غير محدد',
      contactNumber: json['contactNumber'] ?? 'لا يوجد رقم اتصال',
    );
  }

  DoctorEntity toEntity() => DoctorEntity(
      doctorRating: doctorRating.toDouble(),
      doctorId: doctorId,
      fullName: fullName,
      contactNumber: contactNumber,
      specialization: specialization);
}
