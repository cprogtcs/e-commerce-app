import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/util/app_helper.dart';

class PaymentCard extends StatelessWidget {
  final String owner;
  final String number;
  final String amount;
  final List<Color> colors;

  const PaymentCard({
    super.key,
    required this.owner,
    required this.number,
    required this.amount,
    required this.colors,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppHelper.width(context) * 0.8,
      height: AppHelper.height(context) * 0.22,
      margin: EdgeInsets.only(right: AppHelper.width(context) * 0.04),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          colors: [AppColors.cardDarkTop, AppColors.cardDarkBottom],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: const [
          BoxShadow(color: Color(0x1F000000), blurRadius: 16, offset: Offset(0, 8)),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            top: -24,
            right: -24,
            child: Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primary.withValues(alpha: 0.35),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(AppHelper.width(context) * 0.05),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Icon(Icons.contactless, color: Colors.white, size: 28),
                    Text(
                      'VISA',
                      style: AppTextStyles.navTitle.copyWith(
                        color: Colors.white,
                        fontStyle: FontStyle.italic,
                        letterSpacing: 1.5,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                Text(
                  _maskedNumber(number),
                  style: AppTextStyles.body.copyWith(
                    color: Colors.white,
                    fontSize: 18,
                    letterSpacing: 3,
                  ),
                ),
                SizedBox(height: AppHelper.height(context) * 0.018),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'CARD HOLDER',
                          style: AppTextStyles.caption.copyWith(color: Colors.white60),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          owner,
                          style: AppTextStyles.body.copyWith(color: Colors.white),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'EXPIRES',
                          style: AppTextStyles.caption.copyWith(color: Colors.white60),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '12/24',
                          style: AppTextStyles.body.copyWith(color: Colors.white),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _maskedNumber(String raw) {
    final String digits = raw.replaceAll(RegExp(r'\D'), '');
    final String last4 = digits.length >= 4
        ? digits.substring(digits.length - 4)
        : digits.padLeft(4, '0');
    return '****  ****  ****  $last4';
  }
}
