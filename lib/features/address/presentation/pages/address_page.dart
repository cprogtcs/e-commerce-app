import 'package:flutter/material.dart';
import '../../../../core/widgets/main_scaffold.dart';
import '../widgets/address_view.dart';

class AddressPage extends StatelessWidget {
  const AddressPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const MainScaffold(
      isResponsive: true,
      body: AddressView(),
    );
  }
}