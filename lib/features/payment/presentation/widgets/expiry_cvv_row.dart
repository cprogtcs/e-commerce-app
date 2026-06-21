import 'package:flutter/material.dart';
import '../../../../generated/l10n.dart';
import 'labeled_card_field.dart';

/// Combined Expiry + CVV row shown inside the card-details grouped card.
class ExpiryCvvRow extends StatelessWidget {
  final TextEditingController expController;
  final TextEditingController cvvController;

  const ExpiryCvvRow({
    super.key,
    required this.expController,
    required this.cvvController,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: LabeledCardField(
            label: S.of(context).exp,
            hintText: '04/27',
            controller: expController,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: LabeledCardField(
            label: S.of(context).cvv,
            hintText: '763',
            controller: cvvController,
            keyboardType: TextInputType.number,
          ),
        ),
      ],
    );
  }
}
