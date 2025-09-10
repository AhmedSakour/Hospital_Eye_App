import 'package:dartz/dartz.dart';
import 'package:hospital_app/core/errors/failure.dart';
import 'package:hospital_app/features/doctors/domain/entity/doctor_entity.dart';

abstract class DoctorsRepos {
  Future<Either<Failure, List<DoctorEntity>>> getDoctors();
}
