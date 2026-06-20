import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/search_form_widget.dart';

class HomeSearchWidget extends StatelessWidget {
  const HomeSearchWidget({super.key});

  @override
  Widget build(BuildContext context) => Row(
        children: [
          const Expanded(child: SearchWidget()),
          const SizedBox(width: 10),
          IconButton(
            style: const ButtonStyle(
              backgroundColor: WidgetStatePropertyAll(AppColors.primary),
              shape: WidgetStatePropertyAll(
                RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(14)),
                ),
              ),
            ),
            onPressed: () {},
            icon: const Icon(Icons.mic, color: Colors.white),
          ),
        ],
      );
}
  