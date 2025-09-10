import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:hospital_app/core/errors/failure.dart';
import 'package:hospital_app/core/utils/api_services.dart';
import 'package:hospital_app/core/utils/notification_service.dart';
import 'package:hospital_app/features/bookAppointment/data/models/book_appointment_model.dart';
import 'package:hospital_app/features/bookAppointment/domain/entities/book_appointment_entity.dart';
import 'package:hospital_app/features/bookAppointment/domain/repos/book_appointment_repo.dart';

class BookAppointmentRepoImpl implements BookAppointmentRepo {
  @override
  Future<Either<Failure, String>> bookAppointment(
      {required BookAppointmentEntity bookAppointmentEntity}) async {
    try {
      final model = BookAppointmentModel.fromEntity(bookAppointmentEntity);
      final response = await ApiService.post(
        'api/api/newAppointment',
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: model.toFormData(),
      );

      return right(response);
    } catch (e) {
      log(e.toString());
      return left(ServerFailure.fromException(e));
    }
  }

  @override
  Future<void> scheduleAppointmentReminder(
      {required DateTime date, required String doctorName}) {
    return NotificationService.scheduleAppointmentReminder(
        date: date, doctorName: doctorName);
  }
}
