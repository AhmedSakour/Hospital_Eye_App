import 'package:dartz/dartz.dart';
import 'package:hospital_app/core/errors/failure.dart';
import 'package:hospital_app/features/bookAppointment/domain/entities/book_appointment_entity.dart';

abstract class BookAppointmentRepo {
  Future<Either<Failure, String>> bookAppointment(
      {required BookAppointmentEntity bookAppointmentEntity});
  Future<void> scheduleAppointmentReminder(
      {required DateTime date, required String doctorName});
}
