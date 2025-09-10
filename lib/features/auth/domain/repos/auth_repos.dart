import 'package:dartz/dartz.dart';
import 'package:hospital_app/core/errors/failure.dart';
import 'package:hospital_app/features/auth/data/models/user_model.dart';
import 'package:hospital_app/features/auth/domain/entities/user_enity.dart';

abstract class AuthRepos {
  void togglePasswordVisibility(bool isObscure);
  Future<Either<Failure, void>> login(UserModel userModel);
  bool verifyOTP(String code);
  bool isExpiredOTP();
  Future<bool> sendOTP(String email);
  Future<Either<Failure, void>> resetUserPassword(UserEntity userEntity);
}
