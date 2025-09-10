import 'package:dartz/dartz.dart';
import 'package:hospital_app/core/errors/failure.dart';
import 'package:hospital_app/features/newOnlineConsultation/domain/entity/new_online_consultation_entity.dart';

abstract class NewOnlineConsultationRepo {
  Future<Either<Failure, String>> submitConsultation({
    required NewOnlineConsultationEntity newOnlineConsultationEntity,
  });
}
