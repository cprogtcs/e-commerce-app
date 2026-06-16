import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../generated/l10n.dart';

class SavePrimaryAddressSwitch extends StatelessWidget {
  final ValueNotifier<bool> isPrimaryNotifier;

  const SavePrimaryAddressSwitch({
    super.key,
    required this.isPrimaryNotifier,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          S.of(context).save_primary_address,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        ValueListenableBuilder<bool>(
          valueListenable: isPrimaryNotifier,
          builder: (context, value, child) {
            return Switch(
              value: value,
              onChanged: (newValue) => isPrimaryNotifier.value = newValue,
              activeColor: AppColors.green,
            );
          },
        ),
      ],
    );
  }
}
