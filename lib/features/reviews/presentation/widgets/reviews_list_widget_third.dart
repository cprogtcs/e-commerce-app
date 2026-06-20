import 'package:flutter/material.dart';

import 'review_list_item.dart';

class ReviewsListWidgetThird extends StatelessWidget {
  const ReviewsListWidgetThird({
    super.key,
  });

  @override
  Widget build(BuildContext context) => const ReviewListItem(
        name: "Guy Hawkins",
        imagePath: 'assets/guy.png',
        date: "13 Sep, 2020",
      );
}
