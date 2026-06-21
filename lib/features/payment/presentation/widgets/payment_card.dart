import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_gradients.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/util/app_helper.dart';
import 'card_glow_blob.dart';
import 'payment_card_field.dart';

/// Dark graphite credit-card visual with a warm orange glow, masked number
/// and holder / expiry footer. The single reusable card surface for payment.
class PaymentCard extends StatelessWidget {
  final String owner;
  final String number;
  final String expires;

  const PaymentCard({
    super.key,
    required this.owner,
    required this.number,
    this.expires = '04/27',
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppHelper.width(context) * 0.8,
      height: AppHelper.height(context) * 0.22,
      margin: EdgeInsets.only(right: AppHelper.width(context) * 0.04),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: AppGradients.creditCard,
        boxShadow: const [
          BoxShadow(
            color: Color(0x4D1C1C1E),
            blurRadius: 24,
            offset: Offset(0, 12),
            spreadRadius: -6,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: Stack(
          children: [
            const Positioned(
              top: -50,
              right: -50,
              child: CardGlowBlob(),
            ),
            Padding(
              padding: EdgeInsets.all(AppHelper.width(context) * 0.05),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Icon(
                        Icons.contactless,
                        color: AppColors.primaryLight,
                        size: 28,
                      ),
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
                      fontSize: 19,
                      letterSpacing: 3,
                    ),
                  ),
                  SizedBox(height: AppHelper.height(context) * 0.018),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      PaymentCardField(label: 'CARD HOLDER', value: owner),
                      PaymentCardField(label: 'EXPIRES', value: expires),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _maskedNumber(String raw) {
    final String digits = raw.replaceAll(RegExp(r'\D'), '');
    final String last4 = digits.length >= 4
        ? digits.substring(digits.length - 4)
        : digits.padLeft(4, '0');
    return '••••  ••••  ••••  $last4';
  }
}
