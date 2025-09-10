import 'package:dartz/dartz.dart';
import 'package:hospital_app/core/errors/failure.dart';
import 'package:hospital_app/features/onlineConsultations/domain/entities/online_consultations_entity.dart';

abstract class OnlineConsultationsRepo {
  Future<Either<Failure, List<OnlineconsultationsEntity>>>
      getOnlineConsultations();
}
