import 'package:flutter/material.dart';
import '../widgets/back_button_and_title_review.dart';
import '../widgets/reviews_count_and_add_review_button.dart';
import '../widgets/reviews_list_widget_first.dart';
import '../widgets/reviews_list_widget_fourth.dart';
import '../widgets/reviews_list_widget_second.dart';
import '../widgets/reviews_list_widget_third.dart';
import '../widgets/star_rate_widget.dart';
import '../widgets/text_review_widget_first.dart';

class ReviewsPage extends StatefulWidget {
  const ReviewsPage({super.key});

  @override
  State<ReviewsPage> createState() => _ReviewsPageState();
}

class _ReviewsPageState extends State<ReviewsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Form(
          child: Padding(
            padding: const EdgeInsetsGeometry.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                BackButtonAndTitleReview(),
                SizedBox(height: 20),
                ReviewsCountAndAddReviewButton(),
                SizedBox(height: 8),
                StarRateWidget(),
                SizedBox(height: 20),
                ReviewsListWidgetFirst(),
                SizedBox(height: 15),
                TextReviewWidget(),
                SizedBox(height: 20),
                ReviewsListWidgetSecond(),
                SizedBox(height: 15),
                TextReviewWidget(),
                SizedBox(height: 20),
                ReviewsListWidgetThird(),
                SizedBox(height: 15),
                TextReviewWidget(),
                SizedBox(height: 20),
                ReviewsListWidgetFourth(),
                SizedBox(height: 15),
                TextReviewWidget(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
