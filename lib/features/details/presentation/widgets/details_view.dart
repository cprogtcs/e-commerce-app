import 'package:flutter/material.dart';

import 'description_details_second_text_widget.dart';
import 'description_details_text_widget.dart';
import 'description_text_widget.dart';
import 'image_with_app_bar_buttons_widget.dart';
import 'product_images_widget.dart';
import 'product_name_and_price_widget.dart';
import 'product_rating_row.dart';
import 'product_reviews.dart';
import 'product_reviews_widget.dart';
import 'product_sizes.dart';
import 'product_sizes_widget.dart';
import 'product_title_and_price_widget.dart';
import 'review_date_widget.dart';
import 'reviewer_name_and_rating.dart';

/// Scrollable product-details content (image header, title, thumbnails,
/// size selector, description and reviews). The pinned bottom bar and bloc
/// provision live in [DetailsPage].
class DetailsView extends StatelessWidget {
  final String selectedSize;
  final ValueChanged<String> onSizeSelected;

  const DetailsView({
    super.key,
    required this.selectedSize,
    required this.onSizeSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ImageWithAppBarButtonsWidget(),
          const SizedBox(height: 18),
          const ProductImagesWidget(),
          const SizedBox(height: 20),
          const ProductNameAndPriceWidget(),
          const SizedBox(height: 8),
          const ProductRatingRow(),
          const SizedBox(height: 4),
          const ProductTitleAndPriceWidget(),
          const SizedBox(height: 25),
          const ProductSizes(),
          const SizedBox(height: 15),
          ProductSizesWidget(
            selectedSize: selectedSize,
            onSizeSelected: onSizeSelected,
          ),
          const SizedBox(height: 25),
          const DescriptionTextWidget(),
          const SizedBox(height: 10),
          const DescriptionDetailsTextWidget(),
          const SizedBox(height: 25),
          const ProductReviewsWidget(),
          const SizedBox(height: 12),
          const ProductReviews(),
          const SizedBox(height: 12),
          const ReviewerNameAndRating(),
          const SizedBox(height: 5),
          const ReviewDateWidget(),
          const SizedBox(height: 15),
          const DescriptionDetailsSecondTextWidget(),
        ],
      ),
    );
  }
}
