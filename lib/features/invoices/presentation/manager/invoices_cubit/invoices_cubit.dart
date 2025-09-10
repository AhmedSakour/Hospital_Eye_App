// invoices.zip/invoices/presentation/manager/invoices_cubit/invoices_cubit.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_app/features/invoices/domain/repos/invoices_repo.dart';

import 'invoices_state.dart';

class InvoicesCubit extends Cubit<InvoicesState> {
  final InvoicesRepo repo;

  InvoicesCubit(this.repo) : super(InvoicesInitial());

  void fetchInvoices() async {
    emit(InvoicesLoading());
    try {
      final result = await repo.getInvoices();
      result.fold(
        (left) => emit(InvoicesError(left.errorMessage)),
        (right) =>
            right.isEmpty ? emit(InvoicesEmpty()) : emit(InvoicesLoaded(right)),
      );
    } catch (e) {
      emit(InvoicesError(e.toString()));
    }
  }
}
