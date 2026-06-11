import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/reviews_bloc.dart';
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
        child: BlocBuilder<ReviewsBloc, ReviewsState>(
          builder: (context, state) {
            return Padding(
              padding: const EdgeInsets.all(16),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const BackButtonAndTitleReview(),
                    const SizedBox(height: 20),
                    const ReviewsCountAndAddReviewButton(),
                    const SizedBox(height: 8),
                    const StarRateWidget(),
                    const SizedBox(height: 20),
                    const ReviewsListWidgetFirst(),
                    const SizedBox(height: 15),
                    const TextReviewWidget(),
                    const SizedBox(height: 20),
                    const ReviewsListWidgetSecond(),
                    const SizedBox(height: 15),
                    const TextReviewWidget(),
                    const SizedBox(height: 20),
                    const ReviewsListWidgetThird(),
                    const SizedBox(height: 15),
                    const TextReviewWidget(),
                    const SizedBox(height: 20),
                    const ReviewsListWidgetFourth(),
                    const SizedBox(height: 15),
                    const TextReviewWidget(),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
