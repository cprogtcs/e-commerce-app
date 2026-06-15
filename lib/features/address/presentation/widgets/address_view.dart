import 'package:flutter/material.dart';
import '../../../../core/util/app_helper.dart';
import 'address_app_bar.dart';
import 'address_text_field.dart';
import 'save_address_button.dart';
import 'save_primary_address_switch.dart';

class AddressView extends StatelessWidget {
  const AddressView({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AddressAppBar(),

          SizedBox(height: AppHelper.height(context) * 0.03),

          const AddressTextField(
            label: 'Name',
            hintText: 'Enter your name',
          ),

          SizedBox(height: AppHelper.height(context) * 0.02),

          const AddressTextField(
            label: 'Country',
            hintText: 'Enter your country',
          ),

          SizedBox(height: AppHelper.height(context) * 0.02),

          const AddressTextField(
            label: 'City',
            hintText: 'Enter your city',
          ),

          SizedBox(height: AppHelper.height(context) * 0.02),

          const AddressTextField(
            label: 'Phone Number',
            hintText: 'Enter your phone number',
          ),

          SizedBox(height: AppHelper.height(context) * 0.02),

          const AddressTextField(
            label: 'Address',
            hintText: 'Enter your address',
            maxLines: 4,
          ),

          SizedBox(height: AppHelper.height(context) * 0.03),

          const SavePrimaryAddressSwitch(),

          SizedBox(height: AppHelper.height(context) * 0.04),

          const SaveAddressButton(),
        ],
      ),
    );
  }
}