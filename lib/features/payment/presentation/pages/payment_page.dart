import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/router/routs.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/context_colors.dart';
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
          switch (state.status) {
            case BaseStatus.success:
              SnackbarMessage().showSuccessSnackBar(
                message: 'Card Saved Successfully',
                context: context,
              );
              context.pushByNamed(Routs.newCard);
              break;
            case BaseStatus.error:
              SnackbarMessage().showErrorSnackBar(
                message: state.errorMessage ?? 'An error occurred',
                context: context,
              );
              break;
            default:
              break;
          }
        },
        child: MainScaffold(
          backgroundColor: context.groupedSurface,
          appBar: AppBar(
            backgroundColor: context.groupedSurface,
            title: Text(S.of(context).payment, style: AppTextStyles.navTitle),
            leading: IconButton(
              icon: const Icon(
                Icons.arrow_back_ios_new,
                color: AppColors.primary,
                size: 20,
              ),
              onPressed: () => context.popPage(),
            ),
          ),
          body: const PaymentView(),
        ),
      ),
    );
  }
}
