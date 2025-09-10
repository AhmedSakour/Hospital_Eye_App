// invoices.zip/invoices/presentation/manager/invoices_cubit/invoices_cubit.dart

import 'package:flutter/material.dart';
import 'package:hospital_app/core/themes/app_colors.dart';
import 'package:hospital_app/core/themes/app_styles.dart';
import 'package:hospital_app/core/utils/formate_date.dart';
import 'package:hospital_app/core/utils/get_status_color.dart';
import 'package:hospital_app/features/invoices/domain/entity/invoice_entity.dart';

class InvoiceCard extends StatelessWidget {
  final InvoiceEntity invoiceEntity;
  const InvoiceCard({super.key, required this.invoiceEntity});

  @override
  Widget build(BuildContext context) {
    String? formattedIssueDate = formateDate(invoiceEntity.issueDate);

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
                const Icon(Icons.receipt_long,
                    color: AppColors.blueColor, size: 24),
                const SizedBox(width: 8),
                Expanded(
                  child: Text("رقم الفاتورة: ${invoiceEntity.invoiceId}",
                      style: AppStyles.bold17
                          .copyWith(color: AppColors.blueColor)),
                ),
              ],
            ),
            const Divider(height: 20, thickness: 1),
            Row(
              children: [
                Icon(Icons.calendar_today, color: AppColors.darkGrey, size: 20),
                const SizedBox(width: 8),
                Text(
                  "تاريخ الإصدار: $formattedIssueDate",
                  style:
                      AppStyles.regular15.copyWith(color: AppColors.darkGrey),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.attach_money, color: AppColors.darkGrey, size: 20),
                const SizedBox(width: 8),
                Text(
                  "المبلغ الإجمالي: ${invoiceEntity.totalAmount}\$",
                  style:
                      AppStyles.regular15.copyWith(color: AppColors.darkGrey),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.info_outline, color: AppColors.darkGrey, size: 20),
                const SizedBox(width: 8),
                Text(
                  "الحالة:",
                  style:
                      AppStyles.regular15.copyWith(color: AppColors.darkGrey),
                ),
                Text(
                  ' ${invoiceEntity.status}',
                  style: AppStyles.regular15
                      .copyWith(color: getStatusColor(invoiceEntity.status)),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}
