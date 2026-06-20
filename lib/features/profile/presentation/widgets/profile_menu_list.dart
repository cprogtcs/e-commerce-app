import 'package:flutter/material.dart';
import '../../../../core/router/routs.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/context_colors.dart';
import '../../../../core/util/app_extensions.dart';
import '../../../../generated/l10n.dart';
import 'profile_dark_mode_item.dart';
import 'profile_settings_section.dart';
import 'profile_settings_tile.dart';

class ProfileMenuList extends StatelessWidget {
  const ProfileMenuList({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ProfileSettingsSection(
          tiles: [
            ProfileSettingsTile(
              icon: Icons.error_outline,
              iconColor: AppColors.primary,
              title: S.of(context).account_information,
            ),
            ProfileSettingsTile(
              icon: Icons.lock_outline,
              iconColor: AppColors.green,
              title: S.of(context).password,
              onTap: () => context.pushByNamed(Routs.new_password),
            ),
            ProfileSettingsTile(
              icon: Icons.receipt_long,
              iconColor: AppColors.blue,
              title: S.of(context).order,
            ),
            ProfileSettingsTile(
              icon: Icons.credit_card,
              iconColor: AppColors.indigo,
              title: S.of(context).my_cards,
              onTap: () => context.pushByNamed(Routs.newCard),
            ),
            ProfileSettingsTile(
              icon: Icons.favorite,
              iconColor: AppColors.red,
              title: S.of(context).wishlist,
            ),
            ProfileSettingsTile(
              icon: Icons.settings,
              iconColor:
                  context.isDarkMode ? AppColors.grey : AppColors.textPrimary,
              title: S.of(context).settings,
            ),
          ],
        ),
        const SizedBox(height: 16),
        const ProfileSettingsSection(tiles: [ProfileDarkModeItem()]),
      ],
    );
  }
}
