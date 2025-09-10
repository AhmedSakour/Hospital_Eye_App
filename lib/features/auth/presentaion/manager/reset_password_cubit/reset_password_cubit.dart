import 'package:bloc/bloc.dart';
import 'package:hospital_app/features/auth/domain/entities/user_enity.dart';
import 'package:hospital_app/features/auth/domain/repos/auth_repos.dart';
import 'package:meta/meta.dart';

part 'reset_password_state.dart';

class ResetPasswordCubit extends Cubit<ResetPasswordState> {
  ResetPasswordCubit(this.repo) : super(ResetPasswordInitial());
  final AuthRepos repo;
  String? code, email;
  UserEntity? userEntity = UserEntity(userName: "", userPassword: "");

  bool verifyOTP() {
    if (code != null) {
      bool result = repo.verifyOTP(code!);
      result ? emit(VerifyOTPSuccess()) : emit(VerifyOTPFailure());
      return result;
    } else {
      emit(VerifyOTPFailure());
      return false;
    }
  }

  bool isExpiredOTP() {
    return repo.isExpiredOTP();
  }

  sendOTP() async {
    if (email != null) {
      bool result = await repo.sendOTP(email!);
      result ? emit(SentOTPSuccess()) : emit(SentOTPFailure());
    } else {
      emit(SentOTPFailure());
    }
  }

  setUserEmail(String? email) {
    userEntity = userEntity?.copyWith(
        userName: email, userPassword: userEntity!.userPassword);
  }

  setUserPassword(String? password) {
    userEntity = userEntity?.copyWith(
        userName: userEntity!.userName, userPassword: password);
  }

  Future<void> resetUserPassword() async {
    emit(ResetPasswordLoading());
    final result = await repo.resetUserPassword(userEntity!);
    result.fold(
        (l) => emit(ResetPasswordFailure(message: l.errorMessage)),
        (r) =>
            emit(ResetPasswordSuccess(message: 'تم تغيير كلمة المرور بنجاح.')));
  }
}
