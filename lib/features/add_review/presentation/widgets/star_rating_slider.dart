import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../generated/l10n.dart';

/// Centered "How was it?" prompt with a big interactive star row.
///
/// Bound to the existing [ratingNotifier]; tapping a star reports the new
/// rating through [onChanged] (kept identical to preserve bloc wiring).
class StarRatingSlider extends StatelessWidget {
  final ValueNotifier<double> ratingNotifier;
  final Function(double) onChanged;

  const StarRatingSlider({
    super.key,
    required this.ratingNotifier,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            width: double.infinity,
            child: Text(
              S.of(context).how_was_your_experience,
              textAlign: TextAlign.center,
              style: AppTextStyles.subhead.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 16),
          ValueListenableBuilder<double>(
            valueListenable: ratingNotifier,
            builder: (context, rating, _) => Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(5, (index) {
                final value = (index + 1).toDouble();
                final isFilled = rating >= value;
                return GestureDetector(
                  onTap: () {
                    ratingNotifier.value = value;
                    onChanged(value);
                  },
                  behavior: HitTestBehavior.opaque,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    child: Icon(
                      isFilled ? Icons.star_rounded : Icons.star_border_rounded,
                      color: isFilled
                          ? AppColors.primary
                          : AppColors.placeholder,
                      size: 34,
                    ),
                  ),
                );
              }),
            ),
          ),
        ],
      );
}
