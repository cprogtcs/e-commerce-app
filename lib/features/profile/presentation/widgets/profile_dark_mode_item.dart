import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/context_colors.dart';
import '../../../../core/theme/theme_controller.dart';
import '../../../../generated/l10n.dart';
import 'profile_settings_tile.dart';

class ProfileDarkModeItem extends StatelessWidget {
  const ProfileDarkModeItem({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: ThemeController.instance,
      builder: (context, themeMode, child) {
        final isDarkMode = themeMode == ThemeMode.dark;
        return ProfileSettingsTile(
          icon: Icons.dark_mode,
          iconColor:
              context.isDarkMode ? AppColors.grey : AppColors.textPrimary,
          title: S.of(context).dark_mode,
          onTap: () => ThemeController.instance.setDarkMode(!isDarkMode),
          trailing: Switch.adaptive(
            value: isDarkMode,
            onChanged: (value) => ThemeController.instance.setDarkMode(value),
          ),
        );
      },
    );
  }
}
