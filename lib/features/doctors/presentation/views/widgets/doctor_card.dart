import 'package:flutter/material.dart';
import 'package:hospital_app/features/doctors/domain/entity/doctor_entity.dart';

class DoctorCard extends StatelessWidget {
  final DoctorEntity doctorEntity;

  const DoctorCard({super.key, required this.doctorEntity});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.person_outline,
                    color: Colors.blue.shade700, size: 28),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    doctorEntity.fullName,
                    style: const TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            const Divider(height: 20, thickness: 1),
            Row(
              children: [
                const Icon(Icons.medical_services_outlined, size: 22),
                const SizedBox(width: 8),
                Text("التخصص: ${doctorEntity.specialization}"),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.phone, size: 22),
                const SizedBox(width: 8),
                Text("التواصل: ${doctorEntity.contactNumber}"),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(
                  Icons.star,
                  size: 22,
                ),
                const SizedBox(width: 8),
                Text("التقييم: ${doctorEntity.doctorRating}"),
                const SizedBox(width: 8),
                const Icon(
                  Icons.star,
                  size: 22,
                  color: Colors.amber,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
