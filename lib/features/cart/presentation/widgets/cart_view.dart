import 'package:ecommerce_app/core/util/app_extensions.dart';
import 'package:ecommerce_app/features/cart/presentation/widgets/cart_app_bar.dart';
import 'package:ecommerce_app/features/cart/presentation/widgets/cart_item_card.dart';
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
                title: "Men's Tie-Dye T-Shirt\nNike Sportswear",
                price: "\$45 (-\$4.00 Tax)",
                asset: 'assets/sport.png',
              ),
              SizedBox(height: AppHelper.height(context) * 0.02),
              const CartItemCard(
                title: "Men's Tie-Dye T-Shirt\nNike Sportswear",
                price: "\$45 (-\$4.00 Tax)",
                asset: 'assets/nikesportwear.png',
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
