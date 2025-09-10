import 'package:flutter/material.dart';
import 'package:hospital_app/core/themes/app_styles.dart';
import 'package:hospital_app/features/bookAppointment/presentation/manager/book_appointment_cubit/bookappointment_cubit.dart';
import 'package:hospital_app/features/bookAppointment/presentation/views/widgets/date_picker_button.dart';
import 'package:hospital_app/features/bookAppointment/presentation/views/widgets/time_picker_button.dart';

class DateTimeSelectionSection extends StatelessWidget {
  final BookAppointmentCubit cubit;
  final String formattedSelectedDate;
  final String formattedSelectedTime;

  const DateTimeSelectionSection({
    super.key,
    required this.cubit,
    required this.formattedSelectedDate,
    required this.formattedSelectedTime,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("اختر تاريخ ووقت الموعد:", style: AppStyles.semiBold17),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: DatePickerButton(
                cubit: cubit,
                formattedDate: formattedSelectedDate,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: TimePickerButton(
                cubit: cubit,
                formattedTime: formattedSelectedTime,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
