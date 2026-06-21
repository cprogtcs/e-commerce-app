import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_gradients.dart';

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
  static const double _cellWidth = 52;
  static const double _cellHeight = 60;
  static final BorderRadius _cellRadius = BorderRadius.circular(15);

  TextStyle get _cellTextStyle => const TextStyle(
        fontSize: 24,
        color: AppColors.textPrimary,
        fontWeight: FontWeight.w700,
      );

  /// Filled / inactive cell: translucent white glass with a hairline border.
  PinTheme get _defaultPinTheme => PinTheme(
        width: _cellWidth,
        height: _cellHeight,
        textStyle: _cellTextStyle,
        decoration: BoxDecoration(
          color: AppGradients.glassFill,
          borderRadius: _cellRadius,
          border: Border.all(color: AppGradients.glassBorder),
        ),
      );

  /// Active cell: white fill, 2px orange border, soft orange glow.
  PinTheme get _focusedPinTheme => PinTheme(
        width: _cellWidth,
        height: _cellHeight,
        textStyle: _cellTextStyle,
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: _cellRadius,
          border: Border.all(color: AppColors.primary, width: 2),
          boxShadow: AppGradients.primaryGlow,
        ),
      );

  @override
  Widget build(BuildContext context) => Directionality(
        textDirection: TextDirection.ltr,
        child: Pinput(
          length: 4,
          defaultPinTheme: _defaultPinTheme,
          focusedPinTheme: _focusedPinTheme,
          submittedPinTheme: _defaultPinTheme,
          separatorBuilder: (_) => const SizedBox(width: 14),
          onChanged: widget.onChanged,
        ),
      );
}
