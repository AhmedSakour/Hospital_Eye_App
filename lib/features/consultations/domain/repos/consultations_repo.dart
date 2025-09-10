import 'package:dartz/dartz.dart';
import 'package:hospital_app/core/errors/failure.dart';
import 'package:hospital_app/features/consultations/domain/entities/consultations_entity.dart';
import 'package:hospital_app/features/consultations/domain/entities/consultations_rating_entity.dart';

abstract class ConsultationsRepo {
  Future<Either<Failure, List<ConsultationsEntity>>> getConsultations();
  Future<Either<Failure, void>> addRatingToConsultations(
      ConsultationsRatingEntity entity);
}
