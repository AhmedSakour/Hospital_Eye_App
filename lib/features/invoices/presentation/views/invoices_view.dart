// invoices.zip/invoices/presentation/manager/invoices_cubit/invoices_cubit.dart

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_app/core/widgets/custom_app_bar.dart';
import 'package:hospital_app/features/invoices/data/repos_impl/invoices_repo_impl.dart';
import 'package:hospital_app/features/invoices/presentation/manager/invoices_cubit/invoices_cubit.dart';
import 'package:hospital_app/features/invoices/presentation/views/widgets/invoices_body.dart';

class InvoicesView extends StatelessWidget {
  const InvoicesView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => InvoicesCubit(InvoicesRepoImpl())..fetchInvoices(),
      child: const Scaffold(
        appBar: CustomAppBar(
          title: 'الفواتير',
        ),
        body: InvoicesBody(),
      ),
    );
  }
}
