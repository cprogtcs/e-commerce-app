import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/util/app_enums.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../generated/l10n.dart';
import '../blocs/new_card_bloc.dart';

class AddCardFormButton extends StatelessWidget {
  final VoidCallback onPressed;

  const AddCardFormButton({
    super.key,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NewCardBloc, NewCardState>(
      builder: (context, state) {
        final bool isLoading = state.status == BaseStatus.loading;
        return PrimaryButton(
          label: S.of(context).add_card,
          isLoading: isLoading,
          onPressed: isLoading ? null : onPressed,
        );
      },
    );
  }
}
