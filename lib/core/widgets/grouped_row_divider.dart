import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// The iOS hairline separator drawn between rows inside a [GroupedCard].
///
/// Reused across every grouped-style screen (address, payment, profile,
/// new card) so the separator color/thickness stays consistent.
class GroupedRowDivider extends StatelessWidget {
  const GroupedRowDivider({super.key});

  @override
  Widget build(BuildContext context) => const Divider(
        color: AppColors.separator,
        height: 1,
        thickness: 1,
      );
}
