import 'package:flutter/material.dart';

import '../../../../core/widgets/grouped_card.dart';
import 'text_review_widget_first.dart';

/// A single grouped review card: the reviewer header ([reviewer]) over the
/// review body text. Wraps every review entry so the card styling is defined
/// once instead of repeated per reviewer.
class ReviewEntryCard extends StatelessWidget {
  const ReviewEntryCard({
    super.key,
    required this.reviewer,
  });

  /// The reviewer header row (avatar, name, stars, date).
  final Widget reviewer;

  @override
  Widget build(BuildContext context) => GroupedCard(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            reviewer,
            const SizedBox(height: 12),
            const TextReviewWidget(),
          ],
        ),
      );
}
