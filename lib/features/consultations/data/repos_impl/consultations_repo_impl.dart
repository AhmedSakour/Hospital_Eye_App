import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:hospital_app/core/constants/globalss.dart' as globalss;
import 'package:hospital_app/core/errors/failure.dart';
import 'package:hospital_app/core/utils/api_services.dart';
import 'package:hospital_app/features/consultations/data/models/consultations_model.dart';
import 'package:hospital_app/features/consultations/domain/entities/consultations_entity.dart';
import 'package:hospital_app/features/consultations/domain/entities/consultations_rating_entity.dart';
import 'package:hospital_app/features/consultations/domain/repos/consultations_repo.dart';

class ConsultationsRepoImpl extends ConsultationsRepo {
  @override
  Future<Either<Failure, List<ConsultationsEntity>>> getConsultations() async {
    try {
      final jsonData = await ApiService.get(
        'api/api/Consultations',
        headers: {
          'iduser': globalss.patientId,
        },
      );
      final List<dynamic> items = jsonData[r'$values'] ?? [];
      final consultations = items
          .map((item) => ConsultationsModel.fromJson(item).toEntity())
          .toList();
      return right(consultations);
    } catch (e) {
      log(e.toString());
      return left(ServerFailure.fromException(e));
    }
  }

  @override
  Future<Either<Failure, void>> addRatingToConsultations(
      ConsultationsRatingEntity entity) async {
    try {
      //  final model = ConsultationRatingModel.fromEntity(entity);
      await ApiService.post('api/Reviews/Submit', headers: {
        "iduser": entity.patientId.toString(),
      }, body: {
        "patientId": entity.patientId.toString(),
        "doctorId": entity.doctorId.toString(),
        "ratingStars": entity.ratingStars.toString(),
        "comment": "تقييم من الاستضافة المباشرة",
        "consultationId": entity.consultationId.toString()
      });

      return right(null);
    } catch (e) {
      log(e.toString());
      return left(ServerFailure.fromException(e));
    }
  }
}
