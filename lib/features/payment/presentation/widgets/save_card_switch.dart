import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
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
        Expanded(
          child: Text(
            S.of(context).save_card_info,
            style: AppTextStyles.body,
          ),
        ),
        ValueListenableBuilder<bool>(
          valueListenable: saveInfoNotifier,
          builder: (context, value, child) => Switch(
            value: value,
            activeThumbColor: Colors.white,
            activeTrackColor: AppColors.primary,
            onChanged: (newValue) => saveInfoNotifier.value = newValue,
          ),
        ),
      ],
    );
  }
}
