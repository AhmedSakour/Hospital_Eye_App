import 'package:flutter/material.dart';
import 'package:hospital_app/features/auth/presentaion/views/widgets/button_section.dart';
import 'package:hospital_app/features/auth/presentaion/views/widgets/fields_section.dart';
import 'package:hospital_app/features/auth/presentaion/views/widgets/header_section.dart';

class LoginViewBody extends StatefulWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController userController;
  final TextEditingController passController;
  final bool isLoading;
  final bool isObscure;

  final VoidCallback onToggleObscure;
  final VoidCallback onLogin;

  const LoginViewBody({
    required this.formKey,
    required this.userController,
    required this.passController,
    required this.isLoading,
    required this.isObscure,
    required this.onToggleObscure,
    required this.onLogin,
    super.key,
  });

  @override
  State<LoginViewBody> createState() => _LoginViewBodyState();
}

class _LoginViewBodyState extends State<LoginViewBody>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _scaleAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOutBack,
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 25),
        child: Form(
          key: widget.formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 50),
              HeaderSection(scaleAnimation: _scaleAnimation),
              const SizedBox(height: 40),
              Card(
                elevation: 8,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20)),
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(vertical: 30, horizontal: 25),
                  child: Column(
                    children: [
                      FieldsSection(widget: widget),
                      const SizedBox(height: 15),
                      ButtonSection(widget: widget)
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
