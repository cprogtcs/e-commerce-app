import 'package:flutter/material.dart';
import '../../../../core/theme/context_colors.dart';
import '../../../../core/widgets/grouped_card.dart';
import '../../../../generated/l10n.dart';
import 'payment_text_field.dart';
import 'save_card_switch.dart';

/// Grouped "CARD DETAILS" card: owner, number, exp + cvv rows and the
/// save-info toggle, separated by iOS hairlines.
class CardDetailsGroup extends StatelessWidget {
  final TextEditingController ownerController;
  final TextEditingController numberController;
  final TextEditingController expController;
  final TextEditingController cvvController;
  final ValueNotifier<bool> saveInfoNotifier;

  const CardDetailsGroup({
    super.key,
    required this.ownerController,
    required this.numberController,
    required this.expController,
    required this.cvvController,
    required this.saveInfoNotifier,
  });

  @override
  Widget build(BuildContext context) {
    final Divider hairline = Divider(color: context.hairline, height: 1);
    return GroupedCard(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: PaymentTextField(
              label: S.of(context).card_owner,
              hintText: 'ABD',
              controller: ownerController,
            ),
          ),
          hairline,
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: PaymentTextField(
              label: S.of(context).card_number,
              hintText: '0985991415',
              controller: numberController,
              keyboardType: TextInputType.number,
            ),
          ),
          hairline,
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: PaymentTextField(
              label: S.of(context).exp,
              hintText: '24/24',
              controller: expController,
            ),
          ),
          hairline,
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: PaymentTextField(
              label: S.of(context).cvv,
              hintText: '7763',
              controller: cvvController,
              keyboardType: TextInputType.number,
            ),
          ),
          hairline,
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: SaveCardSwitch(saveInfoNotifier: saveInfoNotifier),
          ),
        ],
      ),
    );
  }
}
