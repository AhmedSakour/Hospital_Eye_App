import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_app/core/constants/app_routes.dart';
import 'package:hospital_app/core/models/modal_bottom_sheet_model.dart';
import 'package:hospital_app/core/themes/app_colors.dart';
import 'package:hospital_app/core/themes/app_styles.dart';
import 'package:hospital_app/core/widgets/custom_button.dart';
import 'package:hospital_app/core/widgets/show_custom_modal_bottom_sheet.dart';
import 'package:hospital_app/features/auth/presentaion/manager/reset_password_cubit/reset_password_cubit.dart';
import 'package:hospital_app/features/auth/presentaion/views/widgets/create_new_password_fields_section.dart';

class CreateNewPasswordViewBody extends StatefulWidget {
  const CreateNewPasswordViewBody({
    super.key,
  });

  @override
  State<CreateNewPasswordViewBody> createState() =>
      _CreateNewPasswordViewBodyState();
}

class _CreateNewPasswordViewBodyState extends State<CreateNewPasswordViewBody> {
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final resetCubit = BlocProvider.of<ResetPasswordCubit>(context);
    return BlocListener<ResetPasswordCubit, ResetPasswordState>(
      listener: (context, state) {
        if (state is ResetPasswordFailure) {
          showCustomModalBottomSheet(
            context,
            ModalBottomSheetModel(
              onTap: () {
                Navigator.pop(context);
              },
              title: 'فشل',
              backgroundColorIcon: Colors.red,
              descritpion: 'حدث خطأ ما يرجى إعادة المحاولة لاحقا',
              icon: Icons.error,
            ),
          );
        }
        if (state is ResetPasswordSuccess) {
          showCustomModalBottomSheet(
            context,
            ModalBottomSheetModel(
              onTap: () {
                Navigator.pushReplacementNamed(context, AppRoutes.login);
              },
              title: 'نجاح',
              descritpion: 'تم تغيير كلمة المرور بنجاح',
              backgroundColorIcon: AppColors.greenColor,
              icon: Icons.check,
            ),
          );
        }
      },
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 66),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'أدخل كلمة المرور الجديدة ',
                  style: AppStyles.regular20
                      .copyWith(color: Theme.of(context).colorScheme.onPrimary),
                ),
                const SizedBox(height: 40),
                CreateNewPasswordFieldsSection(cubit: resetCubit),
                const SizedBox(height: 60),
                CustomButton(
                  backgroundColor: AppColors.blueColor,
                  title: 'إنشاء كلمة المرور',
                  onTap: () {
                    if (formKey.currentState!.validate()) {
                      resetCubit.resetUserPassword();
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
