// invoices.zip/invoices/presentation/views/widgets/invoices_body.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_app/core/utils/get_custom_box_decoration.dart';
import 'package:hospital_app/core/widgets/custom_empty_view.dart';
import 'package:hospital_app/core/widgets/custom_error_view.dart';
import 'package:hospital_app/core/widgets/custom_loading_view.dart';
import 'package:hospital_app/features/invoices/presentation/manager/invoices_cubit/invoices_cubit.dart';
import 'package:hospital_app/features/invoices/presentation/manager/invoices_cubit/invoices_state.dart';
import 'package:hospital_app/features/invoices/presentation/views/widgets/invoice_card.dart';

class InvoicesBody extends StatelessWidget {
  const InvoicesBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: getCustomBoxDecoration(),
      child: BlocBuilder<InvoicesCubit, InvoicesState>(
        builder: (context, state) {
          if (state is InvoicesLoading) {
            return const CustomLoadingView(
              height: 150,
            );
          } else if (state is InvoicesError) {
            return CustomErrorView(
              message: state.message,
              onPressed: () {
                context.read<InvoicesCubit>().fetchInvoices();
              },
            );
          } else if (state is InvoicesEmpty) {
            return const CustomEmptyView(
              message: 'لا توجد فواتير حاليًا.',
            );
          } else if (state is InvoicesLoaded) {
            return ListView.builder(
              itemCount: state.invoices.length,
              itemBuilder: (context, index) {
                return InvoiceCard(invoiceEntity: state.invoices[index]);
              },
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
