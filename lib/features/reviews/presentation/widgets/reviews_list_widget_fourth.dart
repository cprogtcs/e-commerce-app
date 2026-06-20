import 'package:flutter/material.dart';

import 'review_list_item.dart';

class ReviewsListWidgetFourth extends StatelessWidget {
  const ReviewsListWidgetFourth({
    super.key,
  });

  @override
  Widget build(BuildContext context) => const ReviewListItem(
        name: "Savannah Nguyen",
        imagePath: 'assets/shirt.png',
        date: "13 Sep, 2020",
      );
}
