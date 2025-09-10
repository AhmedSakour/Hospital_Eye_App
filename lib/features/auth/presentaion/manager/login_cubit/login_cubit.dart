// features/login/cubit/login_cubit.dart

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_app/features/auth/data/models/user_model.dart';
import 'package:hospital_app/features/auth/domain/repos/auth_repos.dart';

import 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit(this.authRepos) : super(LoginInitial());

  final TextEditingController userController = TextEditingController();
  final TextEditingController passController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  bool isObscure = true;
  final AuthRepos authRepos;
  void togglePasswordVisibility() {
    isObscure = !isObscure;
    emit(LoginInitial());
  }

  Future<void> login(BuildContext context, UserModel userModel) async {
    if (!formKey.currentState!.validate()) return;

    emit(LoginLoading());

    try {
      var result = await authRepos.login(userModel);
      result.fold(
        (left) => emit(LoginFailure(left.errorMessage)),
        (right) => emit(LoginSuccess()),
      );
    } catch (e) {
      emit(LoginFailure("حدث خطأ غير متوقع. تحقق من اتصال الإنترنت."));
    }
  }

  @override
  Future<void> close() {
    userController.dispose();
    passController.dispose();
    return super.close();
  }
}
