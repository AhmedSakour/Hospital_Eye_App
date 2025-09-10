import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:email_otp/email_otp.dart';
import 'package:hospital_app/core/constants/globalss.dart' as globalss;
import 'package:hospital_app/core/errors/failure.dart';
import 'package:hospital_app/core/utils/api_services.dart';
import 'package:hospital_app/features/auth/data/models/user_model.dart';
import 'package:hospital_app/features/auth/domain/entities/user_enity.dart';
import 'package:hospital_app/features/auth/domain/repos/auth_repos.dart';

class AuthReposImpl extends AuthRepos {
  @override
  Future<Either<Failure, void>> login(UserModel userModel) async {
    final endpoint =
        'api/api/login?un=${userModel.userName}&pw=${userModel.userPassword}';

    try {
      final jsonData = await ApiService.get(endpoint);

      globalss.patientId = jsonData["patientId"].toString();
      globalss.userId = jsonData["userId"].toString();
      globalss.firstName = jsonData["firstName"] ?? "";
      globalss.lastName = jsonData["lastName"] ?? "";
      globalss.dateOfBirth = jsonData["dateOfBirth"] ?? "";
      globalss.gender = jsonData["gender"] ?? "";
      globalss.contactNumber = jsonData["contactNumber"] ?? "";
      globalss.address = jsonData["address"] ?? "";
      globalss.emergencyContact = jsonData["emergencyContact"] ?? "";

      final user = jsonData["user"];
      globalss.username = user["username"] ?? "";
      globalss.passwordHash = user["passwordHash"] ?? "";
      globalss.email = user["email"] ?? "";
      globalss.role = user["role"] ?? "";
      globalss.isActive = user["isActive"].toString();
      globalss.createdAt = user["createdAt"] ?? "";

      return right(null);
    } catch (e) {
      return left(ServerFailure.fromException(e));
    }
  }

  @override
  void togglePasswordVisibility(bool isObscure) {
    isObscure = !isObscure;
  }

  @override
  bool verifyOTP(String code) {
    return EmailOTP.verifyOTP(otp: code);
  }

  @override
  Future<bool> sendOTP(String email) async {
    return await EmailOTP.sendOTP(email: email);
  }

  @override
  bool isExpiredOTP() {
    return EmailOTP.isOtpExpired();
  }

  @override
  Future<Either<Failure, void>> resetUserPassword(UserEntity userEntity) async {
    try {
      final model = UserModel.fromEntity(userEntity);
      await ApiService.post(
        'api/Api/UpdatePasswordAfterVerification',
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: model.toFormData(),
      );
      return right(null);
    } catch (e) {
      log(e.toString());
      return left(ServerFailure.fromException(e));
    }
  }
}
