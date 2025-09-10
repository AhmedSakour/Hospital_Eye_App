import 'package:flutter/material.dart';
import 'package:hospital_app/core/models/modal_bottom_sheet_model.dart';
import 'package:hospital_app/core/themes/app_colors.dart';
import 'package:hospital_app/core/themes/app_styles.dart';
import 'package:hospital_app/core/widgets/custom_button.dart';

void showCustomModalBottomSheet(
    BuildContext context, ModalBottomSheetModel modalBottomSheetModel) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (context) => Stack(
      alignment: Alignment.topCenter,
      children: [
        Container(
          margin: const EdgeInsets.only(top: 40),
          padding: const EdgeInsets.fromLTRB(24, 56, 24, 24),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                modalBottomSheetModel.title,
                style: AppStyles.regular20
                    .copyWith(color: AppColors.blackColor, fontSize: 28),
              ),
              const SizedBox(height: 14),
              Text(modalBottomSheetModel.descritpion,
                  textAlign: TextAlign.center,
                  style: AppStyles.regular15
                      .copyWith(color: AppColors.blackColor)),
              const SizedBox(height: 24),
              CustomButton(
                title: 'حسنا',
                onTap: modalBottomSheetModel.onTap,
                backgroundColor: modalBottomSheetModel.backgroundColorIcon,
              ),
            ],
          ),
        ),
        CircleAvatar(
          backgroundColor: modalBottomSheetModel.backgroundColorIcon,
          radius: 40,
          child: Icon(modalBottomSheetModel.icon,
              color: AppColors.whiteColor, size: 40),
        ),
      ],
    ),
  );
}
