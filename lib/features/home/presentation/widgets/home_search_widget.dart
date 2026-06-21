import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/soft_card.dart';
import '../../../../generated/l10n.dart';

/// Glass search bar: leading grey search icon, grey hint and a trailing
/// orange mic icon, all inside one rounded translucent surface.
class HomeSearchWidget extends StatelessWidget {
  const HomeSearchWidget({super.key});

  @override
  Widget build(BuildContext context) => SoftCard(
        radius: 15,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        child: Row(
          children: [
            const Icon(Icons.search, color: AppColors.textSecondary, size: 22),
            const SizedBox(width: 10),
            Expanded(
              child: TextField(
                style: AppTextStyles.body,
                decoration: InputDecoration(
                  isDense: true,
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 14),
                  hintText: S.of(context).search,
                  hintStyle: AppTextStyles.body
                      .copyWith(color: AppColors.textSecondary),
                ),
              ),
            ),
            const SizedBox(width: 8),
            const Icon(Icons.mic, color: AppColors.primary, size: 22),
          ],
        ),
      );
}
