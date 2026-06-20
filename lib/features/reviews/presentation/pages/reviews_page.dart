import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/context_colors.dart';
import '../blocs/reviews_bloc.dart';
import '../widgets/back_button_and_title_review.dart';
import '../widgets/review_entry_card.dart';
import '../widgets/reviews_count_and_add_review_button.dart';
import '../widgets/reviews_list_widget_first.dart';
import '../widgets/reviews_list_widget_fourth.dart';
import '../widgets/reviews_list_widget_second.dart';
import '../widgets/reviews_list_widget_third.dart';
import '../widgets/star_rate_widget.dart';

class ReviewsPage extends StatefulWidget {
  const ReviewsPage({super.key});

  @override
  State<ReviewsPage> createState() => _ReviewsPageState();
}

class _ReviewsPageState extends State<ReviewsPage> {
  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: context.groupedSurface,
        body: SafeArea(
          child: BlocBuilder<ReviewsBloc, ReviewsState>(
            builder: (context, state) => SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  BackButtonAndTitleReview(),
                  SizedBox(height: 20),
                  ReviewsCountAndAddReviewButton(),
                  SizedBox(height: 12),
                  StarRateWidget(),
                  SizedBox(height: 20),
                  ReviewEntryCard(reviewer: ReviewsListWidgetFirst()),
                  SizedBox(height: 12),
                  ReviewEntryCard(reviewer: ReviewsListWidgetSecond()),
                  SizedBox(height: 12),
                  ReviewEntryCard(reviewer: ReviewsListWidgetThird()),
                  SizedBox(height: 12),
                  ReviewEntryCard(reviewer: ReviewsListWidgetFourth()),
                ],
              ),
            ),
          ),
        ),
      );
}
