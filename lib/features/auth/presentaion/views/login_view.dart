import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_app/core/constants/app_routes.dart';
import 'package:hospital_app/features/auth/data/models/user_model.dart';
import 'package:hospital_app/features/auth/data/repos_impl/auth_repos_impl.dart';
import 'package:hospital_app/features/auth/presentaion/manager/login_cubit/login_cubit.dart';
import 'package:hospital_app/features/auth/presentaion/manager/login_cubit/login_state.dart';
import 'package:hospital_app/features/auth/presentaion/views/widgets/login_view_body.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  late LoginCubit loginCubit;

  @override
  void initState() {
    super.initState();
    loginCubit = LoginCubit(AuthReposImpl());
  }

  @override
  void dispose() {
    loginCubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<LoginCubit>.value(
      value: loginCubit,
      child: BlocConsumer<LoginCubit, LoginState>(
        listener: (context, state) {
          if (state is LoginFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          } else if (state is LoginSuccess) {
            Navigator.pushReplacementNamed(context, AppRoutes.home);
          }
        },
        builder: (context, state) {
          final cubit = context.read<LoginCubit>();

          return Directionality(
            textDirection: TextDirection.rtl,
            child: Scaffold(
              backgroundColor: Colors.blue.shade50,
              body: LoginViewBody(
                formKey: cubit.formKey,
                userController: cubit.userController,
                passController: cubit.passController,
                isLoading: state is LoginLoading,
                isObscure: cubit.isObscure,
                onToggleObscure: cubit.togglePasswordVisibility,
                onLogin: () {
                  cubit.login(
                    context,
                    UserModel(
                      userName: cubit.userController.text.trim(),
                      userPassword: cubit.passController.text.trim(),
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
