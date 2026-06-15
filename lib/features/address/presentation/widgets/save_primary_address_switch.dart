import 'package:flutter/material.dart';

class SavePrimaryAddressSwitch extends StatefulWidget {
  const SavePrimaryAddressSwitch({super.key});

  @override
  State<SavePrimaryAddressSwitch> createState() =>
      _SavePrimaryAddressSwitchState();
}

class _SavePrimaryAddressSwitchState
    extends State<SavePrimaryAddressSwitch> {
  bool isEnabled = true;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Text(
          'Save as primary address',
          style: TextStyle(
            fontWeight: FontWeight.w600,
          ),
        ),
        const Spacer(),
        Switch(
          value: isEnabled,
          onChanged: (value) {
            setState(() {
              isEnabled = value;
            });
          },
        ),
      ],
    );
  }
}