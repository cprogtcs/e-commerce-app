import 'package:flutter/material.dart';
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
      padding: EdgeInsets.all(AppHelper.width(context) * 0.05),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
          colors: colors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                owner,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Text(
                'VISA',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
          ),
          const Spacer(),
          const Text(
            'Visa Classic',
            style: TextStyle(color: Colors.white70, fontSize: 14),
          ),
          const SizedBox(height: 8),
          Text(
            number,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            amount,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
