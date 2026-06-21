import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../generated/l10n.dart';

class SavePrimaryAddressSwitch extends StatelessWidget {
  final ValueNotifier<bool> isPrimaryNotifier;

  const SavePrimaryAddressSwitch({
    super.key,
    required this.isPrimaryNotifier,
  });

  @override
  Widget build(BuildContext context) => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              S.of(context).save_primary_address,
              style: AppTextStyles.body,
            ),
          ),
          ValueListenableBuilder<bool>(
            valueListenable: isPrimaryNotifier,
            builder: (context, value, child) => Switch(
              value: value,
              activeThumbColor: Colors.white,
              activeTrackColor: AppColors.green,
              onChanged: (newValue) => isPrimaryNotifier.value = newValue,
            ),
          ),
        ],
      );
}
