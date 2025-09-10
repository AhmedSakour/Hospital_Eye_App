import 'package:dartz/dartz.dart';
import 'package:hospital_app/core/constants/globalss.dart' as globalss;
import 'package:hospital_app/core/errors/failure.dart';
import 'package:hospital_app/core/utils/api_services.dart';
import 'package:hospital_app/features/onlineConsultations/data/models/online_consultations_model.dart';
import 'package:hospital_app/features/onlineConsultations/domain/entities/online_consultations_entity.dart';
import 'package:hospital_app/features/onlineConsultations/domain/repos/online_consultations_repo.dart';

class OnlineConsultationsRepoImpl extends OnlineConsultationsRepo {
  @override
  Future<Either<Failure, List<OnlineconsultationsEntity>>>
      getOnlineConsultations() async {
    try {
      final jsonData = await ApiService.get(
        'api/api/OnlineConsultations',
        headers: {
          'iduser': globalss.patientId,
        },
      );
      final List<dynamic> items = jsonData[r'$values'] ?? [];

      final onlineConsultations = items
          .map((item) => OnlineConsultationsModel.fromJson(item).toEntity())
          .toList();

      return right(onlineConsultations);
    } catch (e) {
      return left(ServerFailure.fromException(e));
    }
  }
}
