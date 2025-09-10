import 'package:dartz/dartz.dart';
import 'package:hospital_app/core/errors/failure.dart';
import 'package:hospital_app/features/medicalRecords/domain/entity/medical_record_entity.dart';

abstract class MedicalRecordsRepo {
  Future<Either<Failure, List<MedicalRecordEntity>>> getMedicalRecords();
}
