import 'package:flutter/material.dart';

import 'review_list_item.dart';

class ReviewsListWidgetFirst extends StatelessWidget {
  const ReviewsListWidgetFirst({
    super.key,
  });

  @override
  Widget build(BuildContext context) => const ReviewListItem(
        name: "Jenny Wilson",
        imagePath: 'assets/tshirt.png',
        date: "13 Sep, 2020",
        avatarRadius: 28,
      );
}
