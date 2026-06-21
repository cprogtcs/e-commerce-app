import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/util/app_helper.dart';
import '../../../../core/widgets/grouped_card.dart';
import '../../../../core/widgets/grouped_row_divider.dart';
import '../../../../core/widgets/section_caption.dart';
import '../../../../generated/l10n.dart';
import '../blocs/new_card_bloc.dart';
import 'add_card_form_button.dart';
import 'card_expiry_cvv_row.dart';
import 'new_card_text_field.dart';
import 'payment_method_list.dart';
import 'save_card_switch.dart';

class NewCardView extends StatefulWidget {
  const NewCardView({super.key});

  @override
  State<NewCardView> createState() => _NewCardViewState();
}

class _NewCardViewState extends State<NewCardView> {
  late final TextEditingController _ownerController;
  late final TextEditingController _numberController;
  late final TextEditingController _expController;
  late final TextEditingController _cvvController;
  late final ValueNotifier<int> _methodIndexNotifier;
  late final ValueNotifier<bool> _saveInfoNotifier;

  @override
  void initState() {
    super.initState();
    _ownerController = TextEditingController();
    _numberController = TextEditingController();
    _expController = TextEditingController();
    _cvvController = TextEditingController();
    _methodIndexNotifier = ValueNotifier<int>(0);
    _saveInfoNotifier = ValueNotifier<bool>(true);
  }

  @override
  void dispose() {
    _ownerController.dispose();
    _numberController.dispose();
    _expController.dispose();
    _cvvController.dispose();
    _methodIndexNotifier.dispose();
    _saveInfoNotifier.dispose();
    super.dispose();
  }

  void _onAddCardPressed() => context.read<NewCardBloc>().add(
        AddCardPressed(
          owner: _ownerController.text,
          cardNumber: _numberController.text,
          exp: _expController.text,
          cvv: _cvvController.text,
          paymentMethodIndex: _methodIndexNotifier.value,
        ),
      );

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    final double gap = AppHelper.height(context) * 0.028;
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: EdgeInsets.only(top: gap, bottom: gap),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SectionCaption(l10n.payment_method),
                PaymentMethodList(selectedIndexNotifier: _methodIndexNotifier),
                SizedBox(height: gap),
                SectionCaption(l10n.details),
                GroupedCard(
                  child: Column(
                    children: [
                      NewCardTextField(
                        label: l10n.card_owner,
                        hintText: 'ABD',
                        controller: _ownerController,
                      ),
                      const GroupedRowDivider(),
                      NewCardTextField(
                        label: l10n.card_number,
                        hintText: '0000 0000 0000',
                        controller: _numberController,
                        keyboardType: TextInputType.number,
                      ),
                      const GroupedRowDivider(),
                      CardExpiryCvvRow(
                        expController: _expController,
                        cvvController: _cvvController,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: gap),
                GroupedCard(
                  child: SaveCardSwitch(saveInfoNotifier: _saveInfoNotifier),
                ),
              ],
            ),
          ),
        ),
        AddCardFormButton(onPressed: _onAddCardPressed),
      ],
    );
  }
}
