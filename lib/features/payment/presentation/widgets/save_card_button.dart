import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/util/app_enums.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../generated/l10n.dart';
import '../blocs/payment_bloc.dart';

class SaveCardButton extends StatelessWidget {
  final VoidCallback onPressed;

  const SaveCardButton({
    super.key,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PaymentBloc, PaymentState>(
      builder: (context, state) => PrimaryButton(
        label: S.of(context).save_card,
        isLoading: state.status == BaseStatus.loading,
        onPressed: onPressed,
      ),
    );
  }
}
