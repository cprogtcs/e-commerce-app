import 'package:flutter/material.dart';

import 'cart_bag_button_widget.dart';
import 'home_greeting_widget.dart';

/// Home header row: greeting + user name on the left, cart bag button with a
/// count badge on the right.
class TobBarWidget extends StatelessWidget {
  const TobBarWidget({super.key});

  @override
  Widget build(BuildContext context) => const Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Flexible(child: HomeGreetingWidget()),
          CartBagButtonWidget(),
        ],
      );
}
