import 'package:flutter/material.dart';
import 'package:hospital_app/core/utils/formate_date.dart';
import 'package:hospital_app/core/utils/get_status_color.dart';
import 'package:hospital_app/features/onlineConsultations/domain/entities/online_consultations_entity.dart';

class OnlineConsultationCard extends StatelessWidget {
  final OnlineconsultationsEntity onlineconsultationsEntity;
  const OnlineConsultationCard({
    super.key,
    required this.onlineconsultationsEntity,
  });

  @override
  Widget build(BuildContext context) {
    String? formattedQuestionDate =
        formateDate(onlineconsultationsEntity.questionDate);

    String? formattedAnswerDate =
        formateDate(onlineconsultationsEntity.answerDate);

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
                Icon(Icons.question_answer_outlined,
                    color: Colors.blue.shade700, size: 24),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    "سؤالك: ${onlineconsultationsEntity.questionText}",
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
                  "تاريخ السؤال: $formattedQuestionDate",
                  style: TextStyle(fontSize: 16, color: Colors.grey.shade800),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.chat_outlined,
                    color: Colors.grey.shade600, size: 20),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    "الرد: ${onlineconsultationsEntity.answerText}",
                    style: TextStyle(fontSize: 16, color: Colors.grey.shade800),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.calendar_today,
                    color: Colors.grey.shade600, size: 20),
                const SizedBox(width: 8),
                Text(
                  "تاريخ الرد: ${formattedAnswerDate ?? ''}",
                  style: TextStyle(fontSize: 16, color: Colors.grey.shade800),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(Icons.info_outline, color: Colors.grey.shade600, size: 20),
                const SizedBox(width: 8),
                Text(
                  "الحالة: ${onlineconsultationsEntity.status}",
                  style: TextStyle(
                    fontSize: 16,
                    color: getStatusColor(onlineconsultationsEntity.status!),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
