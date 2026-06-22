import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../generated/l10n.dart';
import '../blocs/product_details_bloc.dart';

/// "Total Price" label + the live price from [ProductDetailsBloc].
class ProductDetailsTotalPrice extends StatelessWidget {
  const ProductDetailsTotalPrice({super.key});

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<ProductDetailsBloc, ProductDetailsState>(
        buildWhen: (previous, current) => previous.price != current.price,
        builder: (context, state) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(S.of(context).total_price, style: AppTextStyles.bodyMuted),
            const SizedBox(height: 4),
            Text('\$${state.price}', style: AppTextStyles.navTitle),
          ],
        ),
      );
}
