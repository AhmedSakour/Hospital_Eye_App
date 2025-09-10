import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:hospital_app/core/errors/failure.dart';
import 'package:hospital_app/core/utils/api_services.dart';
import 'package:hospital_app/features/doctors/data/models/doctor_model.dart';
import 'package:hospital_app/features/doctors/domain/entity/doctor_entity.dart';
import 'package:hospital_app/features/doctors/domain/repos/doctors_repos.dart';

class DoctorsReposImpl extends DoctorsRepos {
  @override
  Future<Either<Failure, List<DoctorEntity>>> getDoctors() async {
    try {
      final jsonData = await ApiService.get('api/api/Doctors');
      final List<dynamic> items = jsonData[r'$values'] ?? [];

      final doctors =
          items.map((item) => DoctorModel.fromJson(item).toEntity()).toList();

      return right(doctors);
    } catch (e) {
      log(e.toString());
      return left(ServerFailure.fromException(e));
    }
  }
}
