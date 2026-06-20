import 'package:ecommerce_app/core/di/dependency_injection.dart';
import 'package:ecommerce_app/core/theme/app_colors.dart';
import 'package:ecommerce_app/core/theme/app_text_styles.dart';
import 'package:ecommerce_app/core/widgets/grouped_card.dart';
import 'package:ecommerce_app/core/widgets/image_placeholder_box.dart';
import 'package:ecommerce_app/features/details/presentation/blocs/details_bloc.dart';
import 'package:ecommerce_app/features/details/presentation/pages/details_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// A single "New Arrival" grid card: image slot, product name and an
/// orange rating pill. Tapping opens the product details screen.
class ProductCardWidget extends StatelessWidget {
  final String name;
  final String image;

  const ProductCardWidget({
    super.key,
    required this.name,
    required this.image,
  });

  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => BlocProvider<DetailsBloc>(
              create: (_) => getIt<DetailsBloc>(),
              child: const DetailsPage(),
            ),
          ),
        ),
        child: GroupedCard(
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: ImagePlaceholderBox(
                  child: Image.asset(
                    image,
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 6),
              Row(
                children: const [
                  Icon(Icons.star, size: 14, color: AppColors.primary),
                  SizedBox(width: 4),
                  Text('4.5', style: AppTextStyles.bodyMuted),
                ],
              ),
            ],
          ),
        ),
      );
}
