import 'package:flutter/material.dart';

class NewArrivalTopBarRowWidget extends StatelessWidget {
  const NewArrivalTopBarRowWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          "New Arrival",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),

        TextButton(onPressed: () {}, child: const Text("View All")),
      ],
    );
  }
}
