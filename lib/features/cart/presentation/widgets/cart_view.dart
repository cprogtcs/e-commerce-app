import 'package:ecommerce_app/core/util/app_extensions.dart';
import 'package:ecommerce_app/features/cart/presentation/widgets/cart_app_bar.dart';
import 'package:ecommerce_app/features/cart/presentation/widgets/cart_item_card.dart';
import 'package:ecommerce_app/features/cart/presentation/widgets/cart_item_thumbnail.dart';
import 'package:ecommerce_app/features/cart/presentation/widgets/checkout_button.dart';
import 'package:ecommerce_app/features/cart/presentation/widgets/delivery_address_section.dart';
import 'package:ecommerce_app/features/cart/presentation/widgets/order_info_section.dart';
import 'package:ecommerce_app/features/cart/presentation/widgets/payment_method_section.dart';
import 'package:flutter/material.dart';
import '../../../../core/util/app_helper.dart';

class CartView extends StatelessWidget {
  const CartView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const CartAppBar(),
        SizedBox(height: AppHelper.height(context) * 0.02),
        Expanded(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              const CartItemCard(
                title: "Men's Tie-Dye T-Shirt",
                subtitle: 'Nike Sportswear · M',
                price: "\$45",
                quantity: 1,
                icon: Icons.checkroom,
                gradientColors: CartItemThumbnail.peach,
              ),
              SizedBox(height: AppHelper.height(context) * 0.02),
              const CartItemCard(
                title: "Men's Tie-Dye T-Shirt",
                subtitle: 'Nike Sportswear · M',
                price: "\$45",
                quantity: 2,
                icon: Icons.checkroom,
                gradientColors: CartItemThumbnail.blue,
              ),
              SizedBox(height: AppHelper.height(context) * 0.03),
              const DeliveryAddressSection(),
              SizedBox(height: AppHelper.height(context) * 0.02),
              const PaymentMethodSection(),
              SizedBox(height: AppHelper.height(context) * 0.02),
              const OrderInfoSection(),
            ],
          ),
        ),
        SizedBox(height: AppHelper.height(context) * 0.02),
        CheckoutButton(
          onPressed: () => context.pushByNamed('address'),
        ),
        SizedBox(height: AppHelper.height(context) * 0.02),
      ],
    );
  }
}
