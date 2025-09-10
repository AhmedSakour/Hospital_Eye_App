import 'package:flutter/material.dart';
import 'package:hospital_app/core/utils/formate_date.dart';
import 'package:hospital_app/core/utils/get_status_color.dart';
import 'package:hospital_app/features/appointments/domain/entity/appointment_entity.dart';

class AppointmentCard extends StatelessWidget {
  final AppointmentEntity appointment;
  const AppointmentCard({super.key, required this.appointment});

  @override
  Widget build(BuildContext context) {
    String? formattedDate = formateDate(appointment.date);

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("الطبيب:${appointment.doctorName}",
                style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text("الوقت: $formattedDate"),
            Text("السبب:${appointment.contactNumber}"),
            Text("الحالة: ${appointment.status}",
                style: TextStyle(color: getStatusColor(appointment.status))),
          ],
        ),
      ),
    );
  }
}
