// consultations.zip/consultations/presentation/manager/consultations_cubit/consultations_cubit.dart

import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_app/core/themes/app_styles.dart';
import 'package:hospital_app/core/utils/formate_date.dart';
import 'package:hospital_app/features/consultations/domain/entities/consultations_entity.dart';
import 'package:hospital_app/features/consultations/domain/entities/consultations_rating_entity.dart';
import 'package:hospital_app/features/consultations/presentation/manager/consultations_cubit/consultations_cubit.dart';
import 'package:hospital_app/features/consultations/presentation/views/widgets/show_rating_dialog.dart';

class ConsultationCard extends StatefulWidget {
  final ConsultationsEntity consultationsEntity;
  const ConsultationCard({super.key, required this.consultationsEntity});

  @override
  State<ConsultationCard> createState() => _ConsultationCardState();
}

class _ConsultationCardState extends State<ConsultationCard> {
  @override
  Widget build(BuildContext context) {
    String? formattedDate =
        formateDate(widget.consultationsEntity.consultationDate);
    int rate = 0;
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.person, color: Colors.blue.shade700, size: 24),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    "الطبيب: ${widget.consultationsEntity.doctorName}",
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ),
              ],
            ),
            const Divider(height: 20, thickness: 1),
            Row(
              children: [
                Icon(Icons.calendar_today,
                    color: Colors.grey.shade600, size: 20),
                const SizedBox(width: 8),
                Text(
                  "التاريخ: $formattedDate",
                  style: TextStyle(fontSize: 16, color: Colors.grey.shade800),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.medical_services,
                    color: Colors.grey.shade600, size: 20),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    "التشخيص: ${widget.consultationsEntity.diagnosis}",
                    style: TextStyle(fontSize: 16, color: Colors.grey.shade800),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.notes, color: Colors.grey.shade600, size: 20),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    "ملاحظات الطبيب: ${widget.consultationsEntity.doctorNotes}",
                    style: TextStyle(fontSize: 16, color: Colors.grey.shade800),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            widget.consultationsEntity.isRated
                ? const SizedBox()
                : GestureDetector(
                    onTap: () {
                      log(widget.consultationsEntity.consultationId.toString());
                      log(widget.consultationsEntity.doctorId.toString());
                      log(widget.consultationsEntity.patientId.toString());
                      showRatingDailog(
                        context,
                        onRatingUpdate: (rating) {
                          rate = 0;
                          setState(() {
                            rate += rating.round();
                          });
                        },
                        submit: () {
                          log(rate.toString());
                          BlocProvider.of<ConsultationsCubit>(context)
                              .addRatingToConsultations(
                                  ConsultationsRatingEntity(
                                      comment: '',
                                      doctorId:
                                          widget.consultationsEntity.doctorId,
                                      consultationId: widget
                                          .consultationsEntity.consultationId,
                                      patientId:
                                          widget.consultationsEntity.patientId,
                                      ratingStars: rate));
                        },
                      );
                    },
                    child: Row(
                      children: [
                        Icon(Icons.star_border,
                            color: Colors.grey.shade600, size: 20),
                        const SizedBox(width: 8),
                        Text(
                          'قيم الاستشارة ',
                          style: AppStyles.regular15,
                        ),
                      ],
                    ))
          ],
        ),
      ),
    );
  }
}
