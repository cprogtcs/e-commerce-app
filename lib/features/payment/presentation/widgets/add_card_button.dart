import 'package:flutter/material.dart';
import '../../../../core/router/routs.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/util/app_extensions.dart';
import '../../../../core/util/app_helper.dart';
import '../../../../generated/l10n.dart';

class AddCardButton extends StatelessWidget {
  const AddCardButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: AppHelper.height(context) * 0.06,
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.1),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.primary.withOpacity(0.5)),
      ),
      child: InkWell(
        onTap: () => context.pushByNamed(Routs.newCard),
        borderRadius: BorderRadius.circular(10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.add_box_outlined, color: AppColors.primary, size: 20),
            const SizedBox(width: 8),
            Text(
              S.of(context).add_new_card,
              style: const TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
