import 'package:flutter/material.dart';

class ChooseBrandTopBarRowWidget extends StatelessWidget {
  const ChooseBrandTopBarRowWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          "Choose Brand",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),

        TextButton(onPressed: () {}, child: const Text("View All")),
      ],
    );
  }
}
