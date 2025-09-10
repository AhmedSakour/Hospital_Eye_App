import 'package:hospital_app/features/invoices/domain/entity/invoice_entity.dart';

class InvoiceModel {
  final int invoiceId;
  final String issueDate;
  final int totalAmount;
  final String status;

  InvoiceModel(
      {required this.invoiceId,
      required this.issueDate,
      required this.totalAmount,
      required this.status});

  factory InvoiceModel.fromJson(Map<String, dynamic> json) {
    return InvoiceModel(
      invoiceId: json['invoiceId'] ?? 0,
      issueDate: json['issueDate'] ?? '',
      totalAmount: json['totalAmount'] ?? 0.00,
      status: json['status'] ?? 'غير محدد',
    );
  }

  InvoiceEntity toEntity() => InvoiceEntity(
      invoiceId: invoiceId,
      issueDate: issueDate,
      status: status,
      totalAmount: totalAmount);
}
