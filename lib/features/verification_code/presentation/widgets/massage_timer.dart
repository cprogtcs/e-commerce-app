import 'package:flutter/material.dart';

class MassageTimer extends StatelessWidget {
  const MassageTimer({
    super.key,
    required this.seconds,
    this.onResend,
  });

  final int seconds;
  final VoidCallback? onResend;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('00:${seconds.toString().padLeft(2, '0')} - resend confirmation code.'),
        if (onResend != null) ...[
          const SizedBox(width: 12),
          TextButton(
            onPressed: onResend,
            child: const Text('Resend'),
          ),
        ],
      ],
    );
  }
}
