import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../generated/l10n.dart';
import 'new_card_text_field.dart';

/// The combined Expiry (MM/YY) + CVV row shown inside the card-details
/// [GroupedCard]: two compact fields split by a hairline vertical divider.
class CardExpiryCvvRow extends StatelessWidget {
  final TextEditingController expController;
  final TextEditingController cvvController;

  const CardExpiryCvvRow({
    super.key,
    required this.expController,
    required this.cvvController,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    return Row(
      children: [
        Expanded(
          child: NewCardTextField(
            label: l10n.exp,
            hintText: 'MM/YY',
            controller: expController,
          ),
        ),
        const SizedBox(width: 12),
        const SizedBox(
          height: 24,
          child: VerticalDivider(
            color: AppColors.separator,
            width: 1,
            thickness: 1,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: NewCardTextField(
            label: l10n.cvv,
            hintText: '•••',
            controller: cvvController,
            keyboardType: TextInputType.number,
          ),
        ),
      ],
    );
  }
}
