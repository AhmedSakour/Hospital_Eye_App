import 'package:hospital_app/features/doctors/domain/entity/doctor_entity.dart';

abstract class NewOnlineConsultationState {}

class NewOnlineConsultationInitial extends NewOnlineConsultationState {}

class NewOnlineConsultationLoading extends NewOnlineConsultationState {}

class NewOnlineConsultationLoaded extends NewOnlineConsultationState {
  final List<DoctorEntity> doctors;
  NewOnlineConsultationLoaded(this.doctors);
}

class NewOnlineConsultationError extends NewOnlineConsultationState {
  final String message;
  NewOnlineConsultationError(this.message);
}

class NewOnlineConsultationSuccess extends NewOnlineConsultationState {
  final String message;
  NewOnlineConsultationSuccess(this.message);
}

class NewOnlineConsultationSubmitting extends NewOnlineConsultationState {}

class NewOnlineConsultationSubmissionSuccess
    extends NewOnlineConsultationState {
  final String message;
  NewOnlineConsultationSubmissionSuccess(this.message);
}

class NewOnlineConsultationSubmissionError extends NewOnlineConsultationState {
  final String message;
  NewOnlineConsultationSubmissionError(this.message);
}
