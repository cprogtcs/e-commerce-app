import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/util/app_helper.dart';
import '../../../../core/widgets/section_caption.dart';
import '../blocs/payment_bloc.dart';
import 'add_card_button.dart';
import 'card_details_group.dart';
import 'card_list.dart';
import 'save_card_button.dart';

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
                const SectionCaption('Card Details'),
                CardDetailsGroup(
                  ownerController: _ownerController,
                  numberController: _numberController,
                  expController: _expController,
                  cvvController: _cvvController,
                  saveInfoNotifier: _saveInfoNotifier,
                ),
                SizedBox(height: AppHelper.height(context) * 0.02),
              ],
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.only(bottom: AppHelper.height(context) * 0.015),
          child: SaveCardButton(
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
        ),
      ],
    );
  }
}
