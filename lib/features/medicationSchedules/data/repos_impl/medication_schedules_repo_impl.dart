import 'package:dartz/dartz.dart';
import 'package:hospital_app/core/constants/globalss.dart' as globalss;
import 'package:hospital_app/core/errors/failure.dart';
import 'package:hospital_app/core/utils/api_services.dart';
import 'package:hospital_app/features/medicationSchedules/data/models/medication_schedules_model.dart';
import 'package:hospital_app/features/medicationSchedules/domain/entities/medication_schedules_entity.dart';
import 'package:hospital_app/features/medicationSchedules/domain/repos/medication_schedules_repo.dart';

class MedicationSchedulesRepoImpl extends MedicationSchedulesRepo {
  @override
  Future<Either<Failure, List<MedicationSchedulesEntity>>>
      getMedicationSchedules() async {
    try {
      final jsonData = await ApiService.get(
        'api/api/MedicationSchedules',
        headers: {
          'iduser': globalss.patientId,
        },
      );

      final List<dynamic> items = jsonData[r'$values'] ?? [];

      final medicationSchedules = items
          .map((item) => MedicationSchedulesModel.fromJson(item).toEntity())
          .toList();

      return right(medicationSchedules);
    } catch (e) {
      return left(ServerFailure.fromException(e));
    }
  }
}
