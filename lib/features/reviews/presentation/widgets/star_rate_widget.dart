import 'package:flutter/material.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/grouped_card.dart';
import '../../../../generated/l10n.dart';
import 'review_rating_bar.dart';
import 'review_stars_row.dart';

/// Reviews summary card: big average score with stars and total count on the
/// left, and the 5..1 rating-distribution bars on the right.
class StarRateWidget extends StatelessWidget {
  const StarRateWidget({
    super.key,
  });

  static const List<double> _distribution = <double>[0.85, 0.55, 0.3, 0.12];

  @override
  Widget build(BuildContext context) => GroupedCard(
        radius: 18,
        padding: const EdgeInsets.all(18),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "4.7",
                  style: AppTextStyles.largeTitle.copyWith(fontSize: 38),
                ),
                const SizedBox(height: 4),
                const ReviewStarsRow(rating: 5, size: 16),
                const SizedBox(height: 6),
                Text(
                  '45 ${S.of(context).reviews}',
                  style: AppTextStyles.bodyMuted,
                ),
              ],
            ),
            const SizedBox(width: 24),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: List.generate(
                  _distribution.length,
                  (index) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 3),
                    child: Row(
                      children: [
                        Text(
                          '${5 - index}',
                          style: AppTextStyles.bodyMuted,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: ReviewRatingBar(fraction: _distribution[index]),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      );
}
