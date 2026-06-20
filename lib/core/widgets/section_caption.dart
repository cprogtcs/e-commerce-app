import 'package:flutter/material.dart';

import '../theme/app_text_styles.dart';

/// Uppercase muted caption shown above a grouped section
/// (e.g. "CARD DETAILS", "CONTACT", "PAYMENT METHOD").
class SectionCaption extends StatelessWidget {
  final String text;

  const SectionCaption(this.text, {super.key});

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(4, 0, 4, 8),
        child: Text(text.toUpperCase(), style: AppTextStyles.caption),
      );
}
