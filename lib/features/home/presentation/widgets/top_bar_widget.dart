import 'package:flutter/material.dart';

import '../../../../core/router/routs.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/context_colors.dart';
import '../../../../core/util/app_extensions.dart';

class TobBarWidget extends StatelessWidget {
  const TobBarWidget({super.key});

  @override
  Widget build(BuildContext context) => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: () => context.pushByNamed(Routs.profile),
            child: Container(
              height: 44,
              width: 44,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [AppColors.primaryLight, AppColors.primaryDark],
                ),
              ),
              child: const Icon(Icons.person, color: Colors.white, size: 24),
            ),
          ),
          Stack(
            clipBehavior: Clip.none,
            children: [
              IconButton(
                style: ButtonStyle(
                  backgroundColor: WidgetStatePropertyAll(context.fieldSurface),
                ),
                onPressed: () {},
                icon: const Icon(Icons.shopping_bag_outlined),
              ),
              const Positioned(
                right: 2,
                top: 2,
                child: CircleAvatar(
                  radius: 8,
                  backgroundColor: AppColors.primary,
                  child: Text(
                    '2',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      );
}
