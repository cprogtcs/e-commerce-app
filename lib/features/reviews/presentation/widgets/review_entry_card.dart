import 'package:flutter/material.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/grouped_card.dart';
import 'review_entry.dart';
import 'review_list_item.dart';

/// A single glass review card: the reviewer header over the review body text.
/// Driven entirely by a [ReviewEntry] so every reviewer reuses one widget.
class ReviewEntryCard extends StatelessWidget {
  const ReviewEntryCard({
    super.key,
    required this.entry,
    required this.index,
  });

  final ReviewEntry entry;

  /// Position in the list — forwarded to the avatar's alternating gradient.
  final int index;

  @override
  Widget build(BuildContext context) => GroupedCard(
        radius: 18,
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ReviewListItem(
              name: entry.name,
              date: entry.date,
              rating: entry.rating,
              index: index,
            ),
            const SizedBox(height: 12),
            Text(
              entry.body,
              style: AppTextStyles.bodyMuted.copyWith(
                fontSize: 13,
                height: 1.45,
                color: const Color(0xFF3C3C43),
              ),
            ),
          ],
        ),
      );
}
