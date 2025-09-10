import 'package:dartz/dartz.dart';
import 'package:hospital_app/core/constants/globalss.dart' as globalss;
import 'package:hospital_app/core/errors/failure.dart';
import 'package:hospital_app/core/utils/api_services.dart';
import 'package:hospital_app/features/appointments/data/models/appointment_model.dart';
import 'package:hospital_app/features/appointments/domain/entity/appointment_entity.dart';
import 'package:hospital_app/features/appointments/domain/repos/appointments_repos.dart';

class AppointmentsRepoImpl extends AppointmentsRepo {
  @override
  Future<Either<Failure, List<AppointmentEntity>>> getAppointments() async {
    try {
      final jsonData = await ApiService.get(
        'api/api/Appointment',
        headers: {
          'iduser': globalss.patientId,
        },
      );
      final List<dynamic> items = jsonData[r'$values'] ?? [];

      final appointments = items
          .map((item) => AppointmentModel.fromJson(item).toEntity())
          .toList();

      return right(appointments);
    } catch (e) {
      return left(ServerFailure.fromException(e));
    }
  }
}
