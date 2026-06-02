import 'package:flutter/material.dart';

class ProductReviews extends StatelessWidget {
  const ProductReviews({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const CircleAvatar(
          radius: 28,
          backgroundImage: AssetImage('assets/tshirt.png'),
        ),
      ],
    );
  }
}
