import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../generated/l10n.dart';

class RememberMeTextWidget extends StatelessWidget {
  const RememberMeTextWidget({
    super.key,
    required this.isSwitched,
    this.onChanged,
  });

  final bool isSwitched;
  final Function(bool)? onChanged;

  @override
  Widget build(BuildContext context) => GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onChanged == null ? null : () => onChanged!(!isSwitched),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                color: isSwitched ? AppColors.primary : Colors.transparent,
                borderRadius: BorderRadius.circular(7),
                border: Border.all(
                  color: isSwitched ? AppColors.primary : AppColors.placeholder,
                  width: 1.5,
                ),
              ),
              child: isSwitched
                  ? const Icon(Icons.check, size: 15, color: Colors.white)
                  : null,
            ),
            const SizedBox(width: 10),
            Text(S.of(context).remember_me, style: AppTextStyles.body),
          ],
        ),
      );
}
