import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/util/app_extensions.dart';
import '../../../../core/widgets/main_scaffold.dart';
import '../widgets/order_confirmed_view.dart';

class OrderConfirmedPage extends StatelessWidget {
  const OrderConfirmedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MainScaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: AppColors.primary,
            size: 20,
          ),
          onPressed: () => context.popPage(),
        ),
      ),
      body: const OrderConfirmedView(),
    );
  }
}
