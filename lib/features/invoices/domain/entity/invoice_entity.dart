class InvoiceEntity {
  final int invoiceId;
  final String issueDate;
  final int totalAmount;
  final String status;

  InvoiceEntity(
      {required this.invoiceId,
      required this.issueDate,
      required this.totalAmount,
      required this.status});
}
