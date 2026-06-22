import 'package:ecommerce_app/features/details/presentation/widgets/product_sizes_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/util/app_enums.dart';
import '../../../../core/util/app_helper.dart';
import '../../../../generated/l10n.dart';
import '../blocs/product_details_bloc.dart';
import 'product_details_bottom_bar.dart';
import 'product_details_description.dart';
import 'product_details_image_header.dart';
import 'product_details_name_and_price.dart';
import 'product_details_size_header.dart';
import 'product_details_thumbnails.dart';

/// Layout for the product details screen: a scrollable gallery + info column
/// with the pinned price/add-to-cart bar at the bottom. Renders from
/// [ProductDetailsBloc] state via an exhaustive [BaseStatus] switch.
class ProductDetailsView extends StatelessWidget {
  const ProductDetailsView({super.key});

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<ProductDetailsBloc, ProductDetailsState>(
        builder: (context, state) {
          switch (state.status) {
            case BaseStatus.initial:
            case BaseStatus.loading:
              return const Center(
                child: CircularProgressIndicator(color: AppColors.primary),
              );
            case BaseStatus.error:
              return Center(
                child: Text(state.errorMessage ?? S.of(context).error),
              );
            case BaseStatus.success:
            case BaseStatus.resendSuccess:
              return Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ProductDetailsImageHeader(image: state.selectedImage),
                          SizedBox(height: AppHelper.height(context) * 0.02),
                          ProductDetailsThumbnails(
                            images: state.images,
                            selectedIndex: state.selectedImageIndex,
                          ),
                          SizedBox(height: AppHelper.height(context) * 0.025),
                          ProductDetailsNameAndPrice(price: state.price),
                          SizedBox(height: AppHelper.height(context) * 0.03),
                          const ProductDetailsSizeHeader(),
                          SizedBox(height: AppHelper.height(context) * 0.015),
                          ProductSizesWidget(
                            selectedSize: state.selectedSize,
                            onSizeSelected: (size) => context
                                .read<ProductDetailsBloc>()
                                .add(SelectProductSizeEvent(size)),
                          ),
                          SizedBox(height: AppHelper.height(context) * 0.03),
                          const ProductDetailsDescription(),
                        ],
                      ),
                    ),
                  ),
                  const ProductDetailsBottomBar(),
                ],
              );
          }
        },
      );
}
