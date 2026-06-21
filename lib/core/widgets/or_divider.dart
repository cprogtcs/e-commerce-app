import 'package:flutter/material.dart';

import '../theme/app_text_styles.dart';

class OrDivider extends StatelessWidget {
  final String label;

  const OrDivider({super.key, required this.label});

  @override
  Widget build(BuildContext context) => Row(
        children: [
          const Expanded(
            child: Divider(color: Color(0x1F3C3C43), thickness: 1),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              label,
              style: AppTextStyles.bodyMuted.copyWith(fontSize: 12),
            ),
          ),
          const Expanded(
            child: Divider(color: Color(0x1F3C3C43), thickness: 1),
          ),
        ],
      );
}
