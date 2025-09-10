import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:hospital_app/core/errors/failure.dart';
import 'package:hospital_app/core/utils/api_services.dart';
import 'package:hospital_app/features/newOnlineConsultation/data/models/new_online_consultation_model.dart';
import 'package:hospital_app/features/newOnlineConsultation/domain/entity/new_online_consultation_entity.dart';
import 'package:hospital_app/features/newOnlineConsultation/domain/repos/new_online_consultation_repo.dart';

class NewOnlineConsultationRepoImpl extends NewOnlineConsultationRepo {
  @override
  Future<Either<Failure, String>> submitConsultation(
      {NewOnlineConsultationEntity? newOnlineConsultationEntity}) async {
    log(newOnlineConsultationEntity!.questionText.toString());
    log(newOnlineConsultationEntity.doctorId.toString());
    log(newOnlineConsultationEntity.patientId.toString());
    try {
      final model =
          NewOnlineConsultationModel.fromEntity(newOnlineConsultationEntity);
      final responseData =
          await ApiService.post('api/api/newOnlineConsultations',
              headers: {
                'Content-Type': 'application/x-www-form-urlencoded',
              },
              body: model.toFormData());
      if (responseData == "success") {
        return right(responseData);
      } else {
        return left(
            ServerFailure('فشل إرسال استشارتك. يرجى المحاولة مرة أخرى.'));
      }
    } catch (e) {
      return left(ServerFailure.fromException(e));
    }
  }
}
