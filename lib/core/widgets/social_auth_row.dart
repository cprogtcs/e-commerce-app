import 'package:flutter/material.dart';

import 'social_auth_button.dart';

class SocialAuthRow extends StatelessWidget {
  const SocialAuthRow({super.key});

  @override
  Widget build(BuildContext context) => Row(
        children: [
          Expanded(
            child: SocialAuthButton(label: 'Apple', icon: Icons.apple),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: SocialAuthButton(
              label: 'Google',
              icon: Icons.g_mobiledata_rounded,
            ),
          ),
        ],
      );
}
