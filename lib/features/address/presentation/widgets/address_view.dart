import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/widgets/grouped_card.dart';
import '../../../../core/widgets/grouped_row_divider.dart';
import '../../../../core/widgets/section_caption.dart';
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

  void _onSavePressed() => context.read<AddressBloc>().add(
        SaveAddressPressed(
          name: _nameController.text,
          country: _countryController.text,
          city: _cityController.text,
          phoneNumber: _phoneController.text,
          address: _addressController.text,
          isPrimary: _isPrimaryNotifier.value,
        ),
      );

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 8),
          const AddressAppBar(),
          const SizedBox(height: 24),
          const SectionCaption('Contact'),
          GroupedCard(
            child: Column(
              children: [
                AddressTextField(
                  label: l10n.name,
                  hintText: l10n.enter_name,
                  controller: _nameController,
                ),
                const GroupedRowDivider(),
                AddressTextField(
                  label: l10n.phone_number,
                  hintText: l10n.enter_phone,
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          SectionCaption(l10n.address),
          GroupedCard(
            child: Column(
              children: [
                AddressTextField(
                  label: l10n.country,
                  hintText: l10n.enter_country,
                  controller: _countryController,
                ),
                const GroupedRowDivider(),
                AddressTextField(
                  label: l10n.city,
                  hintText: l10n.enter_city,
                  controller: _cityController,
                ),
                const GroupedRowDivider(),
                AddressTextField(
                  label: l10n.address,
                  hintText: l10n.enter_address,
                  controller: _addressController,
                  maxLines: 4,
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          GroupedCard(
            child: SavePrimaryAddressSwitch(
              isPrimaryNotifier: _isPrimaryNotifier,
            ),
          ),
          const SizedBox(height: 32),
          SaveAddressButton(onPressed: _onSavePressed),
        ],
      ),
    );
  }
}
