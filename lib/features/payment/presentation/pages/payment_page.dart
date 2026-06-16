import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/util/app_enums.dart';
import '../../../../core/util/app_extensions.dart';
import '../../../../core/util/snackbar_message.dart';
import '../../../../core/widgets/main_scaffold.dart';
import '../../../../generated/l10n.dart';
import '../blocs/payment_bloc.dart';
import '../widgets/payment_view.dart';

class PaymentPage extends StatelessWidget {
  const PaymentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PaymentBloc(),
      child: BlocListener<PaymentBloc, PaymentState>(
        listener: (context, state) {
          if (state.status == BaseStatus.success) {
            SnackbarMessage().showSuccessSnackBar(
              message: 'Card Saved Successfully',
              context: context,
            );
            context.popPage();
          } else if (state.status == BaseStatus.error) {
            SnackbarMessage().showErrorSnackBar(
              message: state.errorMessage ?? 'An error occurred',
              context: context,
            );
          }
        },
        child: MainScaffold(
          appBar: AppBar(
            title: Text(S.of(context).payment),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => context.popPage(),
            ),
          ),
          body: const PaymentView(),
        ),
      ),
    );
  }
}
