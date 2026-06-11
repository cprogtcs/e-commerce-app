import 'package:ecommerce_app/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/details_bloc.dart';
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
  void initState() {
    super.initState();
    context.read<DetailsBloc>().add(LoadProductDetailsEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: BlocBuilder<DetailsBloc, DetailsState>(
          builder: (context, state) {
            if (state is DetailsLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is DetailsLoaded) {
              return SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const ImageWithAppBarButtonsWidget(),
                      const SizedBox(height: 20),
                      const ProductTitleAndPriceWidget(),
                      const ProductNameAndPriceWidget(),
                      const SizedBox(height: 20),
                      const ProductImagesWidget(),
                      const SizedBox(height: 25),
                      const ProductSizes(),
                      const SizedBox(height: 15),
                      ProductSizesWidget(
                        selectedSize: state.selectedSize,
                        onSizeSelected: (size) {
                          context.read<DetailsBloc>().add(SelectProductSizeEvent(size));
                        },
                      ),
                      const SizedBox(height: 25),
                      const DescriptionTextWidget(),
                      const SizedBox(height: 10),
                      const DescriptionDetailsTextWidget(),
                      const SizedBox(height: 25),
                      const ProductReviewsWidget(),
                      const ProductReviews(),
                      const SizedBox(width: 12),
                      const Column(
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
              );
            } else if (state is DetailsFailure) {
              return Center(child: Text(state.message));
            }
            return const SizedBox();
          },
        ),
      ),
    );
  }
}
