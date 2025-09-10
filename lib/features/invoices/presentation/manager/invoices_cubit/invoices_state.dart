// invoices.zip/invoices/presentation/manager/invoices_cubit/invoices_state.dart
import 'package:hospital_app/features/invoices/domain/entity/invoice_entity.dart';

abstract class InvoicesState {}

class InvoicesInitial extends InvoicesState {}

class InvoicesLoading extends InvoicesState {}

class InvoicesLoaded extends InvoicesState {
  final List<InvoiceEntity> invoices;
  InvoicesLoaded(this.invoices);
}

class InvoicesError extends InvoicesState {
  final String message;
  InvoicesError(this.message);
}

class InvoicesEmpty extends InvoicesState {}
