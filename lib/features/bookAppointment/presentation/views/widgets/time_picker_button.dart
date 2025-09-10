import 'package:flutter/material.dart';
import 'package:hospital_app/core/themes/app_colors.dart';
import 'package:hospital_app/features/bookAppointment/presentation/manager/book_appointment_cubit/bookappointment_cubit.dart';

class TimePickerButton extends StatelessWidget {
  final BookAppointmentCubit cubit;
  final String formattedTime;

  const TimePickerButton({
    super.key,
    required this.cubit,
    required this.formattedTime,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: () async {
        final TimeOfDay? picked = await showTimePicker(
          context: context,
          initialTime:
              cubit.bookAppointmentEntity?.appointmentTime ?? TimeOfDay.now(),
          builder: (context, child) {
            return Theme(
              data: ThemeData.light().copyWith(
                colorScheme: const ColorScheme.light(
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
        cubit.setSelectedTime(picked);
      },
      icon: const Icon(Icons.access_time),
      label: Text(
        formattedTime,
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
