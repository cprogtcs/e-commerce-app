import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../generated/l10n.dart';

class SaveCardSwitch extends StatelessWidget {
  final ValueNotifier<bool> saveInfoNotifier;

  const SaveCardSwitch({
    super.key,
    required this.saveInfoNotifier,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          S.of(context).save_card_info,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: AppColors.textPrimary,
          ),
        ),
        ValueListenableBuilder<bool>(
          valueListenable: saveInfoNotifier,
          builder: (context, value, child) {
            return Switch(
              value: value,
              onChanged: (newValue) => saveInfoNotifier.value = newValue,
              activeColor: AppColors.green,
            );
          },
        ),
      ],
    );
  }
}
