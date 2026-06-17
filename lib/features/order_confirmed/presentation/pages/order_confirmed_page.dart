import 'package:flutter/material.dart';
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
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.popPage(),
        ),
      ),
      body: const OrderConfirmedView(),
    );
  }
}
