import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';

class AppPinPut extends StatefulWidget {
  const AppPinPut({
    super.key,
    required this.onChanged,
  });

  final ValueChanged<String> onChanged;

  @override
  State<AppPinPut> createState() => _AppPinPutState();
}

class _AppPinPutState extends State<AppPinPut> {
  PinTheme pinTheme({Color? borderColor, double width = 1, Color? fillColor}) {
    return PinTheme(
      width: 77,
      height: 98,
      textStyle: const TextStyle(
        fontSize: 22,
        color: Color.fromRGBO(30, 60, 87, 1),
        fontWeight: FontWeight.w600,
      ),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black26),
        borderRadius: BorderRadius.circular(10),
        color: Colors.white,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Pinput(
      defaultPinTheme: pinTheme(),
      onChanged: widget.onChanged,
    );
  }
}
