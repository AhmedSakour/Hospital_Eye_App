import 'package:hospital_app/features/auth/domain/entities/user_enity.dart';

class UserModel {
  final String? userName;
  final String? userPassword;

  UserModel({required this.userName, required this.userPassword});

  factory UserModel.fromEntity(UserEntity entity) {
    return UserModel(
        userName: entity.userName, userPassword: entity.userPassword);
  }

  Map<String, dynamic> toFormData() {
    return {
      'username': userName,
      'newPassword': userPassword,
    };
  }
}
