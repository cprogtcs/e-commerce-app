import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/util/app_helper.dart';
import '../../../../generated/l10n.dart';
import '../blocs/payment_bloc.dart';
import 'add_card_button.dart';
import 'card_list.dart';
import 'payment_text_field.dart';
import 'save_card_button.dart';
import 'save_card_switch.dart';

class PaymentView extends StatefulWidget {
  const PaymentView({super.key});

  @override
  State<PaymentView> createState() => _PaymentViewState();
}

class _PaymentViewState extends State<PaymentView> {
  late final TextEditingController _ownerController;
  late final TextEditingController _numberController;
  late final TextEditingController _expController;
  late final TextEditingController _cvvController;
  late final ValueNotifier<bool> _saveInfoNotifier;

  @override
  void initState() {
    super.initState();
    _ownerController = TextEditingController();
    _numberController = TextEditingController();
    _expController = TextEditingController();
    _cvvController = TextEditingController();
    _saveInfoNotifier = ValueNotifier<bool>(true);
  }

  @override
  void dispose() {
    _ownerController.dispose();
    _numberController.dispose();
    _expController.dispose();
    _cvvController.dispose();
    _saveInfoNotifier.dispose();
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
                const CardList(),
                SizedBox(height: AppHelper.height(context) * 0.02),
                const AddCardButton(),
                SizedBox(height: AppHelper.height(context) * 0.03),
                PaymentTextField(
                  label: S.of(context).card_owner,
                  hintText: 'ABD',
                  controller: _ownerController,
                ),
                SizedBox(height: AppHelper.height(context) * 0.02),
                PaymentTextField(
                  label: S.of(context).card_number,
                  hintText: '0985991415',
                  controller: _numberController,
                  keyboardType: TextInputType.number,
                ),
                SizedBox(height: AppHelper.height(context) * 0.02),
                Row(
                  children: [
                    Expanded(
                      child: PaymentTextField(
                        label: S.of(context).exp,
                        hintText: '24/24',
                        controller: _expController,
                      ),
                    ),
                    SizedBox(width: AppHelper.width(context) * 0.04),
                    Expanded(
                      child: PaymentTextField(
                        label: S.of(context).cvv,
                        hintText: '7763',
                        controller: _cvvController,
                        keyboardType: TextInputType.number,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: AppHelper.height(context) * 0.03),
                SaveCardSwitch(saveInfoNotifier: _saveInfoNotifier),
                SizedBox(height: AppHelper.height(context) * 0.02),
              ],
            ),
          ),
        ),
        SaveCardButton(
          onPressed: () {
            context.read<PaymentBloc>().add(
                  SaveCardPressed(
                    owner: _ownerController.text,
                    cardNumber: _numberController.text,
                    exp: _expController.text,
                    cvv: _cvvController.text,
                    saveInfo: _saveInfoNotifier.value,
                  ),
                );
          },
        ),
      ],
    );
  }
}
