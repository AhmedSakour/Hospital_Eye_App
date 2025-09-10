import 'package:flutter/material.dart';
import 'package:hospital_app/core/themes/app_colors.dart';

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({
    super.key,
    this.controller,
    this.isObscure = false,
    this.onToggleObscure,
    required this.labelText,
    required this.hintText,
    this.validator,
    this.suffixIcon,
    this.onChanged,
    this.prefixIcon,
  });

  final TextEditingController? controller;
  final bool isObscure;
  final VoidCallback? onToggleObscure;
  final String labelText;
  final String hintText;
  final String? Function(String?)? validator;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final Function(String)? onChanged;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
        controller: controller,
        keyboardType: TextInputType.text,
        obscureText: isObscure,
        onChanged: onChanged,
        decoration: InputDecoration(
          labelText: labelText,
          hintText: hintText,
          prefixIcon: prefixIcon,
          suffixIcon: suffixIcon,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppColors.blueColor, width: 2),
          ),
        ),
        validator: validator);
  }
}
