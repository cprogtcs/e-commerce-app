import 'package:flutter/material.dart';
import '../../../../core/theme/context_colors.dart';
import '../../../../core/widgets/main_scaffold.dart';
import '../widgets/cart_view.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MainScaffold(
      isResponsive: true,
      backgroundColor: context.groupedSurface,
      body: const CartView(),
    );
  }
}
