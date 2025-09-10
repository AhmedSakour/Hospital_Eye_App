class UserEntity {
  final String? userName;
  final String? userPassword;

  UserEntity({required this.userName, required this.userPassword});
  UserEntity copyWith({
    String? userName,
    String? userPassword,
  }) {
    return UserEntity(
        userName: userName ?? this.userName,
        userPassword: userPassword ?? this.userPassword);
  }
}
