import 'package:flutter/material.dart';

class BookAppointmentEntity {
  String? patientId;
  String? doctorId;
  DateTime? appointmentDate;
  String? doctorName;
  String? appointmentDateTime;
  TimeOfDay? appointmentTime;
  String? reasonForVisit;

  BookAppointmentEntity({
    required this.appointmentDateTime,
    this.patientId,
    this.appointmentTime,
    required this.doctorName,
    required this.doctorId,
    this.appointmentDate,
    this.reasonForVisit,
  });
  BookAppointmentEntity copyWith({
    String? appointmentDateTime,
    TimeOfDay? appointmentTime,
    String? patientId,
    String? doctorId,
    DateTime? appointmentDate,
    String? reasonForVisit,
    String? doctorName,
  }) {
    return BookAppointmentEntity(
      doctorName: doctorName ?? this.doctorName,
      appointmentDateTime: appointmentDateTime ?? this.appointmentDateTime,
      appointmentTime: appointmentTime ?? this.appointmentTime,
      patientId: patientId ?? this.patientId,
      doctorId: doctorId ?? this.doctorId,
      appointmentDate: appointmentDate ?? this.appointmentDate,
      reasonForVisit: reasonForVisit ?? this.reasonForVisit,
    );
  }
}
