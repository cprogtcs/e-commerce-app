import 'package:ecommerce_app/core/di/dependency_injection.dart';
import 'package:ecommerce_app/core/theme/app_text_styles.dart';
import 'package:ecommerce_app/core/util/app_extensions.dart';
import 'package:ecommerce_app/core/widgets/soft_card.dart';
import 'package:ecommerce_app/features/details/presentation/blocs/details_bloc.dart';
import 'package:ecommerce_app/features/details/presentation/pages/details_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'product_favorite_button.dart';
import 'product_image_slot.dart';
import 'product_price_rating_row.dart';

/// A single "New Arrival" grid card: a gradient image slot with a favorite
/// heart, the product name, a bold price and an orange rating. Tapping opens
/// the product details screen.
class ProductCardWidget extends StatelessWidget {
  final String name;
  final String image;
  final String price;
  final String rating;
  final Gradient imageGradient;

  /// Optional named route to open on tap. When null, the card falls back to the
  /// shared (legacy) details screen.
  final String? routeName;

  const ProductCardWidget({
    super.key,
    required this.name,
    required this.image,
    this.price = '\$45',
    this.rating = '4.9',
    this.imageGradient = ProductImageSlot.peach,
    this.routeName,
  });

  void _openDetails(BuildContext context) {
    final route = routeName;
    if (route != null) {
      context.pushByNamed(route);
      return;
    }
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => BlocProvider<DetailsBloc>(
          create: (_) => getIt<DetailsBloc>(),
          child: const DetailsPage(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: () => _openDetails(context),
        child: SoftCard(
          radius: 18,
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: ProductImageSlot(
                        image: image,
                        gradient: imageGradient,
                      ),
                    ),
                    const Positioned(
                      top: 6,
                      right: 6,
                      child: ProductFavoriteButton(),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.body.copyWith(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 6),
              ProductPriceRatingRow(price: price, rating: rating),
            ],
          ),
        ),
      );
}
