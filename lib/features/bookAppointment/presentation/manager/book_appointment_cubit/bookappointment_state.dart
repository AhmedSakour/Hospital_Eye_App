import 'package:hospital_app/features/doctors/domain/entity/doctor_entity.dart';

abstract class BookAppointmentState {}

class BookAppointmentInitial extends BookAppointmentState {}

class BookAppointmentLoading extends BookAppointmentState {}

class BookAppointmentLoaded extends BookAppointmentState {
  final List<DoctorEntity> doctors;
  BookAppointmentLoaded(this.doctors);
}

class BookAppointmentError extends BookAppointmentState {
  final String message;
  BookAppointmentError(this.message);
}

class BookAppointmentSuccess extends BookAppointmentState {
  final String message;
  BookAppointmentSuccess(this.message);
}

class BookAppointmentSubmitting extends BookAppointmentState {}

class BookAppointmentSubmissionSuccess extends BookAppointmentState {
  final String message;
  BookAppointmentSubmissionSuccess(this.message);
}

class BookAppointmentSubmissionError extends BookAppointmentState {
  final String message;
  BookAppointmentSubmissionError(this.message);
}
