import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/util/app_enums.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../generated/l10n.dart';
import '../blocs/address_bloc.dart';

class SaveAddressButton extends StatelessWidget {
  final VoidCallback onPressed;

  const SaveAddressButton({
    super.key,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) => BlocBuilder<AddressBloc, AddressState>(
        builder: (context, state) => PrimaryButton(
          label: S.of(context).save_address,
          isLoading: state.status == BaseStatus.loading,
          onPressed: onPressed,
        ),
      );
}
