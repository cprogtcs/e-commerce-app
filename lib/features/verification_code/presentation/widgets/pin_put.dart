import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/context_colors.dart';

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
  PinTheme _defaultPinTheme(BuildContext context) => PinTheme(
        width: 64,
        height: 64,
        textStyle: _cellTextStyle(context),
        decoration: BoxDecoration(
          color: context.fieldSurface,
          borderRadius: BorderRadius.circular(14),
        ),
      );

  PinTheme _focusedPinTheme(BuildContext context) => PinTheme(
        width: 64,
        height: 64,
        textStyle: _cellTextStyle(context),
        decoration: BoxDecoration(
          color: context.cardSurface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.primary, width: 2),
        ),
      );

  PinTheme _submittedPinTheme(BuildContext context) => PinTheme(
        width: 64,
        height: 64,
        textStyle: _cellTextStyle(context),
        decoration: BoxDecoration(
          color: context.cardSurface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.primary, width: 2),
        ),
      );

  TextStyle _cellTextStyle(BuildContext context) => TextStyle(
        fontSize: 22,
        color: Theme.of(context).colorScheme.onSurface,
        fontWeight: FontWeight.w700,
      );

  @override
  Widget build(BuildContext context) => Directionality(
        textDirection: TextDirection.ltr,
        child: Pinput(
          defaultPinTheme: _defaultPinTheme(context),
          focusedPinTheme: _focusedPinTheme(context),
          submittedPinTheme: _submittedPinTheme(context),
          separatorBuilder: (_) => const SizedBox(width: 12),
          onChanged: widget.onChanged,
        ),
      );
}
