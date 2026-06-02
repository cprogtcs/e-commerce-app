import 'package:flutter/material.dart';
import '../widgets/add_to_cart_button.dart';
import '../widgets/description_details_second_text_widget.dart';
import '../widgets/description_text_widget.dart';
import '../widgets/description_details_text_widget.dart';
import '../widgets/image_with_app_bar_buttons_widget.dart';
import '../widgets/product_images_widget.dart';
import '../widgets/product_name_and_price_widget.dart';
import '../widgets/product_reviews.dart';
import '../widgets/product_reviews_widget.dart';
import '../widgets/product_sizes.dart';
import '../widgets/product_sizes_widget.dart';
import '../widgets/product_title_and_price_widget.dart';
import '../widgets/review_date_widget.dart';
import '../widgets/reviewer_name_and_rating.dart';
import '../widgets/total_price_and_add_to_cart_button_widget.dart';

class DetailsPage extends StatefulWidget {
  const DetailsPage({super.key});
  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ImageWithAppBarButtonsWidget(),
                const SizedBox(height: 20),
                ProductTitleAndPriceWidget(),
                ProductNameAndPriceWidget(),
                const SizedBox(height: 20),
                ProductImagesWidget(),
                const SizedBox(height: 25),
                ProductSizes(),
                const SizedBox(height: 15),
                ProductSizesWidget(),
                const SizedBox(height: 25),
                DescriptionTextWidget(),
                const SizedBox(height: 10),
                DescriptionDetailsTextWidget(),
                const SizedBox(height: 25),
                ProductReviewsWidget(),
                ProductReviews(),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ReviewerNameAndRating(),
                    SizedBox(height: 5),
                    ReviewDateWidget(),
                    const SizedBox(height: 15),
                    DescriptionDetailsSecondTextWidget(),
                    const SizedBox(height: 30),
                    TotalPriceAndAddToCartButtonWidget(),
                    AddToCartButton(),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
