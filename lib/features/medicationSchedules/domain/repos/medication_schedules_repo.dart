import 'package:dartz/dartz.dart';
import 'package:hospital_app/core/errors/failure.dart';
import 'package:hospital_app/features/medicationSchedules/domain/entities/medication_schedules_entity.dart';

abstract class MedicationSchedulesRepo {
  Future<Either<Failure, List<MedicationSchedulesEntity>>>
      getMedicationSchedules();
}
