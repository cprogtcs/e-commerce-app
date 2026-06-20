import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/router/routs.dart';
import '../../../../core/theme/context_colors.dart';
import '../../../../core/util/app_enums.dart';
import '../../../../core/util/app_extensions.dart';
import '../../../../core/util/snackbar_message.dart';
import '../../../../core/widgets/main_scaffold.dart';
import '../blocs/address_bloc.dart';
import '../widgets/address_view.dart';

class AddressPage extends StatelessWidget {
  const AddressPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AddressBloc(),
      child: BlocListener<AddressBloc, AddressState>(
        listener: (context, state) {
          switch (state.status) {
            case BaseStatus.success:
              SnackbarMessage().showSuccessSnackBar(
                message: 'Address Saved Successfully',
                context: context,
              );
              context.pushByNamed(Routs.payment);
              break;
            case BaseStatus.error:
              SnackbarMessage().showErrorSnackBar(
                message: state.errorMessage ?? 'An error occurred',
                context: context,
              );
              break;
            case BaseStatus.initial:
            case BaseStatus.loading:
            case BaseStatus.resendSuccess:
              break;
          }
        },
        child: MainScaffold(
          isResponsive: true,
          backgroundColor: context.groupedSurface,
          body: const AddressView(),
        ),
      ),
    );
  }
}
