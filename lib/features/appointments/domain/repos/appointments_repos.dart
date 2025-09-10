import 'package:dartz/dartz.dart';
import 'package:hospital_app/core/errors/failure.dart';
import 'package:hospital_app/features/appointments/domain/entity/appointment_entity.dart';

abstract class AppointmentsRepo {
  Future<Either<Failure, List<AppointmentEntity>>> getAppointments();
}
