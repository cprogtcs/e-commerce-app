import 'package:flutter/material.dart';

import '../../../../core/util/app_helper.dart';
import 'back_button_and_title_review.dart';
import 'review_entry.dart';
import 'review_entry_card.dart';
import 'star_rate_widget.dart';

/// Layout for the reviews screen: header, rating summary card and the stacked
/// review cards. Kept separate from [ReviewsPage] so layout stays free of bloc
/// wiring.
class ReviewsView extends StatelessWidget {
  const ReviewsView({super.key});

  static const List<ReviewEntry> _entries = <ReviewEntry>[
    ReviewEntry(
      name: 'Jenny Wilson',
      date: '13 Sep, 2020',
      body:
          'Lorem ipsum dolor sit amet, consectetur adipiscing elit. '
          'Pellentesque malesuada eget vitae amet...',
    ),
    ReviewEntry(
      name: 'Ronald Richards',
      date: '13 Sep, 2020',
      body:
          'Lorem ipsum dolor sit amet, consectetur adipiscing elit. '
          'Pellentesque malesuada eget vitae amet...',
    ),
    ReviewEntry(
      name: 'Guy Hawkins',
      date: '13 Sep, 2020',
      body:
          'Lorem ipsum dolor sit amet, consectetur adipiscing elit. '
          'Pellentesque malesuada eget vitae amet...',
    ),
    ReviewEntry(
      name: 'Savannah Nguyen',
      date: '13 Sep, 2020',
      body:
          'Lorem ipsum dolor sit amet, consectetur adipiscing elit. '
          'Pellentesque malesuada eget vitae amet...',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final double gap = AppHelper.height(context) * 0.015;
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(vertical: AppHelper.height(context) * 0.01),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const BackButtonAndTitleReview(),
          SizedBox(height: AppHelper.height(context) * 0.025),
          const StarRateWidget(),
          SizedBox(height: AppHelper.height(context) * 0.025),
          for (int i = 0; i < _entries.length; i++) ...[
            ReviewEntryCard(entry: _entries[i], index: i),
            if (i != _entries.length - 1) SizedBox(height: gap),
          ],
        ],
      ),
    );
  }
}
