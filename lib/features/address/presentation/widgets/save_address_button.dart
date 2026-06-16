import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/util/app_enums.dart';
import '../../../../core/util/app_helper.dart';
import '../../../../generated/l10n.dart';
import '../blocs/address_bloc.dart';

class SaveAddressButton extends StatelessWidget {
  final VoidCallback onPressed;

  const SaveAddressButton({
    super.key,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AddressBloc, AddressState>(
      builder: (context, state) {
        return Container(
          height: AppHelper.height(context) * 0.07,
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(16),
          ),
          child: TextButton(
            onPressed: state.status == BaseStatus.loading ? null : onPressed,
            child: state.status == BaseStatus.loading
                ? const CircularProgressIndicator(color: Colors.white)
                : Text(
                    S.of(context).save_address,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
          ),
        );
      },
    );
  }
}
