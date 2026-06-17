import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/util/app_helper.dart';
import '../../../../core/widgets/labeled_text_field.dart';
import '../../../../generated/l10n.dart';
import '../blocs/new_card_bloc.dart';
import 'add_card_form_button.dart';
import 'payment_method_list.dart';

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

  @override
  void initState() {
    super.initState();
    _ownerController = TextEditingController();
    _numberController = TextEditingController();
    _expController = TextEditingController();
    _cvvController = TextEditingController();
    _methodIndexNotifier = ValueNotifier<int>(0);
  }

  @override
  void dispose() {
    _ownerController.dispose();
    _numberController.dispose();
    _expController.dispose();
    _cvvController.dispose();
    _methodIndexNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: AppHelper.height(context) * 0.02),
                PaymentMethodList(selectedIndexNotifier: _methodIndexNotifier),
                SizedBox(height: AppHelper.height(context) * 0.03),
                LabeledTextField(
                  label: S.of(context).card_owner,
                  hintText: 'ABD',
                  controller: _ownerController,
                ),
                SizedBox(height: AppHelper.height(context) * 0.02),
                LabeledTextField(
                  label: S.of(context).card_number,
                  hintText: '0985991415',
                  controller: _numberController,
                  keyboardType: TextInputType.number,
                ),
                SizedBox(height: AppHelper.height(context) * 0.02),
                Row(
                  children: [
                    Expanded(
                      child: LabeledTextField(
                        label: S.of(context).exp,
                        hintText: '24/24',
                        controller: _expController,
                      ),
                    ),
                    SizedBox(width: AppHelper.width(context) * 0.04),
                    Expanded(
                      child: LabeledTextField(
                        label: S.of(context).cvv,
                        hintText: '7763',
                        controller: _cvvController,
                        keyboardType: TextInputType.number,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: AppHelper.height(context) * 0.02),
              ],
            ),
          ),
        ),
        AddCardFormButton(
          onPressed: () {
            context.read<NewCardBloc>().add(
                  AddCardPressed(
                    owner: _ownerController.text,
                    cardNumber: _numberController.text,
                    exp: _expController.text,
                    cvv: _cvvController.text,
                    paymentMethodIndex: _methodIndexNotifier.value,
                  ),
                );
          },
        ),
      ],
    );
  }
}
