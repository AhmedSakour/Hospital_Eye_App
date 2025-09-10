import 'package:dartz/dartz.dart';
import 'package:hospital_app/core/constants/globalss.dart' as globalss;
import 'package:hospital_app/core/errors/failure.dart';
import 'package:hospital_app/core/utils/api_services.dart';
import 'package:hospital_app/features/invoices/data/models/invoice_model.dart';
import 'package:hospital_app/features/invoices/domain/entity/invoice_entity.dart';
import 'package:hospital_app/features/invoices/domain/repos/invoices_repo.dart';

class InvoicesRepoImpl extends InvoicesRepo {
  @override
  Future<Either<Failure, List<InvoiceEntity>>> getInvoices() async {
    try {
      final jsonData = await ApiService.get(
        'api/api/Invoices',
        headers: {
          'iduser': globalss.patientId,
        },
      );
      final List<dynamic> items = jsonData[r'$values'] ?? [];

      final invoices =
          items.map((item) => InvoiceModel.fromJson(item).toEntity()).toList();

      return right(invoices);
    } catch (e) {
      return left(ServerFailure.fromException(e));
    }
  }
}
