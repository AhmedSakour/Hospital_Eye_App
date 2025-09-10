import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:hospital_app/core/constants/globalss.dart' as globalss;
import 'package:hospital_app/core/errors/failure.dart';
import 'package:hospital_app/core/utils/api_services.dart';
import 'package:hospital_app/features/medicalRecords/data/models/medical_record_model.dart';
import 'package:hospital_app/features/medicalRecords/domain/entity/medical_record_entity.dart';
import 'package:hospital_app/features/medicalRecords/domain/repos/medical_records_repo.dart';

class MedicalRecordsRepoImpl extends MedicalRecordsRepo {
  @override
  Future<Either<Failure, List<MedicalRecordEntity>>> getMedicalRecords() async {
    try {
      final jsonData = await ApiService.get(
        'api/api/MedicalRecords',
        headers: {
          'iduser': globalss.patientId,
        },
      );
      final List<dynamic> items = jsonData[r'$values'] ?? [];

      final records = items
          .map((item) => MedicalRecordModel.fromJson(item).toEntity())
          .toList();
      log(records.first.attachmentUrl.toString());
      return right(records);
    } catch (e) {
      return left(ServerFailure.fromException(e));
    }
  }
}
