import 'package:dartz/dartz.dart';
import 'package:hospital_app/core/errors/failure.dart';
import 'package:hospital_app/features/invoices/domain/entity/invoice_entity.dart';

abstract class InvoicesRepo {
  Future<Either<Failure, List<InvoiceEntity>>> getInvoices();
}
