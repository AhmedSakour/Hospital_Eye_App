import 'package:hospital_app/features/appointments/domain/entity/appointment_entity.dart';

class AppointmentModel {
  final String doctorName;
  final String contactNumber;
  final String status;
  final String date;

  AppointmentModel({
    required this.doctorName,
    required this.contactNumber,
    required this.status,
    required this.date,
  });

  factory AppointmentModel.fromJson(Map<String, dynamic> json) {
    return AppointmentModel(
      doctorName: json['doctor'],
      contactNumber: json['contactNumber'],
      status: json['status'],
      date: json['appointmentDateTime'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'doctor': doctorName,
      'contactNumber': contactNumber,
      'status': status,
      'appointmentDateTime': date,
    };
  }

  AppointmentEntity toEntity() => AppointmentEntity(
        doctorName: doctorName,
        contactNumber: contactNumber,
        status: status,
        date: date,
      );
}
