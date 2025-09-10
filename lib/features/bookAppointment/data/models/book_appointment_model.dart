import 'package:hospital_app/features/bookAppointment/domain/entities/book_appointment_entity.dart';

class BookAppointmentModel {
  final String? patientId;
  final String? doctorId;
  final String? appointmentDateTime;
  final String? reasonForVisit;

  BookAppointmentModel({
    this.patientId,
    required this.doctorId,
    required this.appointmentDateTime,
    required this.reasonForVisit,
  });

  factory BookAppointmentModel.fromEntity(BookAppointmentEntity entity) {
    return BookAppointmentModel(
      patientId: entity.patientId,
      doctorId: entity.doctorId,
      appointmentDateTime: entity.appointmentDateTime,
      reasonForVisit: entity.reasonForVisit,
    );
  }

  Map<String, dynamic> toFormData() {
    return {
      'patientId': patientId,
      'doctorId': doctorId,
      'appointmentDateTime': appointmentDateTime,
      'reasonForVisit': reasonForVisit,
    };
  }
}
