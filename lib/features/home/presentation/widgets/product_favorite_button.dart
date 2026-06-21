import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/soft_card.dart';

/// Small glass heart toggle shown at a product card's top-right corner.
/// Filled orange when liked, grey outline otherwise. Local UI-only state held
/// in a [ValueNotifier] (no `setState`).
class ProductFavoriteButton extends StatefulWidget {
  const ProductFavoriteButton({super.key});

  @override
  State<ProductFavoriteButton> createState() => _ProductFavoriteButtonState();
}

class _ProductFavoriteButtonState extends State<ProductFavoriteButton> {
  final ValueNotifier<bool> _liked = ValueNotifier<bool>(false);

  @override
  void dispose() {
    _liked.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<bool>(
        valueListenable: _liked,
        builder: (context, isLiked, _) => GestureDetector(
          onTap: () => _liked.value = !isLiked,
          child: SoftCard(
            radius: 999,
            padding: const EdgeInsets.all(6),
            child: Icon(
              isLiked ? Icons.favorite : Icons.favorite_border,
              size: 16,
              color: isLiked ? AppColors.primary : AppColors.textSecondary,
            ),
          ),
        ),
      );
}
