import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/util/app_helper.dart';
import '../../../../generated/l10n.dart';
import '../blocs/address_bloc.dart';
import 'address_app_bar.dart';
import 'address_text_field.dart';
import 'save_address_button.dart';
import 'save_primary_address_switch.dart';

class AddressView extends StatefulWidget {
  const AddressView({super.key});

  @override
  State<AddressView> createState() => _AddressViewState();
}

class _AddressViewState extends State<AddressView> {
  late final TextEditingController _nameController;
  late final TextEditingController _countryController;
  late final TextEditingController _cityController;
  late final TextEditingController _phoneController;
  late final TextEditingController _addressController;
  late final ValueNotifier<bool> _isPrimaryNotifier;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _countryController = TextEditingController();
    _cityController = TextEditingController();
    _phoneController = TextEditingController();
    _addressController = TextEditingController();
    _isPrimaryNotifier = ValueNotifier<bool>(true);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _countryController.dispose();
    _cityController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _isPrimaryNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AddressAppBar(),
          SizedBox(height: AppHelper.height(context) * 0.03),
          AddressTextField(
            label: S.of(context).name,
            hintText: S.of(context).enter_name,
            controller: _nameController,
          ),
          SizedBox(height: AppHelper.height(context) * 0.02),
          AddressTextField(
            label: S.of(context).country,
            hintText: S.of(context).enter_country,
            controller: _countryController,
          ),
          SizedBox(height: AppHelper.height(context) * 0.02),
          AddressTextField(
            label: S.of(context).city,
            hintText: S.of(context).enter_city,
            controller: _cityController,
          ),
          SizedBox(height: AppHelper.height(context) * 0.02),
          AddressTextField(
            label: S.of(context).phone_number,
            hintText: S.of(context).enter_phone,
            controller: _phoneController,
            keyboardType: TextInputType.phone,
          ),
          SizedBox(height: AppHelper.height(context) * 0.02),
          AddressTextField(
            label: S.of(context).address,
            hintText: S.of(context).enter_address,
            controller: _addressController,
            maxLines: 4,
          ),
          SizedBox(height: AppHelper.height(context) * 0.03),
          SavePrimaryAddressSwitch(isPrimaryNotifier: _isPrimaryNotifier),
          SizedBox(height: AppHelper.height(context) * 0.04),
          SaveAddressButton(
            onPressed: () {
              context.read<AddressBloc>().add(
                    SaveAddressPressed(
                      name: _nameController.text,
                      country: _countryController.text,
                      city: _cityController.text,
                      phoneNumber: _phoneController.text,
                      address: _addressController.text,
                      isPrimary: _isPrimaryNotifier.value,
                    ),
                  );
            },
          ),
        ],
      ),
    );
  }
}
