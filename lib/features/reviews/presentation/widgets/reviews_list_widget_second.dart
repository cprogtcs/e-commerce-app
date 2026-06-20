import 'package:flutter/material.dart';

import 'review_list_item.dart';

class ReviewsListWidgetSecond extends StatelessWidget {
  const ReviewsListWidgetSecond({
    super.key,
  });

  @override
  Widget build(BuildContext context) => const ReviewListItem(
        name: "Ronald Richards",
        imagePath: 'assets/ronald.png',
        date: "13 Sep, 2020",
      );
}
