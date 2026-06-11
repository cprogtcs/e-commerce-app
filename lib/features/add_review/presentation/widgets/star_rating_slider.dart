import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../generated/l10n.dart';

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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            S.of(context).star,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Text('0.0', style: TextStyle(fontWeight: FontWeight.bold)),
              Expanded(
                child: ValueListenableBuilder<double>(
                  valueListenable: ratingNotifier,
                  builder: (context, rating, _) => SliderTheme(
                    data: SliderTheme.of(context).copyWith(
                      activeTrackColor: AppColors.primary,
                      inactiveTrackColor: AppColors.gray,
                      thumbColor: AppColors.primary,
                      overlayColor: AppColors.primary.withAlpha(32),
                      trackHeight: 8.0,
                    ),
                    child: Slider(
                      value: rating,
                      min: 0.0,
                      max: 5.0,
                      divisions: 50,
                      onChanged: (value) {
                        ratingNotifier.value = value;
                        onChanged(value);
                      },
                    ),
                  ),
                ),
              ),
              const Text('5.0', style: TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
        ],
      );
}
