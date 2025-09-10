import 'package:hospital_app/features/doctors/domain/entity/doctor_entity.dart';

abstract class DoctorsState {}

class DoctorsInitial extends DoctorsState {}

class DoctorsLoading extends DoctorsState {}

class DoctorsLoaded extends DoctorsState {
  final List<DoctorEntity> doctors;
  DoctorsLoaded(this.doctors);
}

class DoctorsEmpty extends DoctorsState {}

class DoctorsError extends DoctorsState {
  final String message;
  DoctorsError(this.message);
}
