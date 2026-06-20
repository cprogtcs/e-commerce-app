import 'package:ecommerce_app/core/theme/app_colors.dart';
import 'package:ecommerce_app/core/theme/app_text_styles.dart';
import 'package:ecommerce_app/core/theme/context_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class BrandWidget extends StatelessWidget {
  final String name;
  final String asset;
  final bool selected;

  const BrandWidget({
    super.key,
    required this.name,
    required this.asset,
    this.selected = false,
  });

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        height: 48,
        decoration: BoxDecoration(
          color: selected ? AppColors.primary : context.cardSurface,
          borderRadius: BorderRadius.circular(24),
          boxShadow: const [
            BoxShadow(
              color: Color(0x0D000000),
              blurRadius: 8,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              height: 34,
              width: 34,
              decoration: BoxDecoration(
                color: context.cardSurface,
                shape: BoxShape.circle,
              ),
              padding: const EdgeInsets.all(6),
              child: SvgPicture.asset(asset),
            ),
            const SizedBox(width: 8),
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: Text(
                name,
                style: AppTextStyles.body.copyWith(
                  color: selected ? Colors.white : null,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      );
}
