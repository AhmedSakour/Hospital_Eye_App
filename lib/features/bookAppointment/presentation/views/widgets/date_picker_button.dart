import 'package:flutter/material.dart';
import 'package:hospital_app/core/themes/app_colors.dart';
import 'package:hospital_app/features/bookAppointment/presentation/manager/book_appointment_cubit/bookappointment_cubit.dart';

class DatePickerButton extends StatelessWidget {
  final BookAppointmentCubit cubit;
  final String formattedDate;

  const DatePickerButton({
    super.key,
    required this.cubit,
    required this.formattedDate,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: () async {
        final DateTime? picked = await showDatePicker(
          context: context,
          initialDate:
              cubit.bookAppointmentEntity?.appointmentDate ?? DateTime.now(),
          firstDate: DateTime.now(),
          lastDate: DateTime.now().add(const Duration(days: 365)),
          builder: (context, child) {
            return Theme(
              data: ThemeData.light().copyWith(
                colorScheme: ColorScheme.light(
                  primary: AppColors.blueColor,
                  onPrimary: AppColors.whiteColor,
                  onSurface: AppColors.blackColor,
                ),
                textButtonTheme: TextButtonThemeData(
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.blueColor,
                  ),
                ),
              ),
              child: child!,
            );
          },
        );
        cubit.setSelectedDate(picked);
      },
      icon: const Icon(Icons.calendar_today),
      label: Text(
        formattedDate,
        style: const TextStyle(fontSize: 16),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.whiteColor.withOpacity(0.9),
        foregroundColor: AppColors.blueColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        padding: const EdgeInsets.symmetric(vertical: 15),
        elevation: 3,
      ),
    );
  }
}
