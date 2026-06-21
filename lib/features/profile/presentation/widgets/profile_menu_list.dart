import 'package:flutter/material.dart';
import '../../../../core/router/routs.dart';
import '../../../../core/util/app_extensions.dart';
import '../../../../core/util/app_helper.dart';
import '../../../../generated/l10n.dart';
import 'profile_dark_mode_item.dart';
import 'profile_settings_section.dart';
import 'profile_settings_tile.dart';
import 'profile_tile_gradients.dart';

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
              iconGradient: ProfileTileGradients.account,
              title: S.of(context).account_information,
            ),
            ProfileSettingsTile(
              icon: Icons.lock_outline,
              iconGradient: ProfileTileGradients.password,
              title: S.of(context).password,
              onTap: () => context.pushByNamed(Routs.new_password),
            ),
            ProfileSettingsTile(
              icon: Icons.receipt_long,
              iconGradient: ProfileTileGradients.orders,
              title: S.of(context).order,
            ),
          ],
        ),
        SizedBox(height: AppHelper.height(context) * 0.02),
        ProfileSettingsSection(
          tiles: [
            ProfileSettingsTile(
              icon: Icons.credit_card,
              iconGradient: ProfileTileGradients.cards,
              title: S.of(context).my_cards,
              onTap: () => context.pushByNamed(Routs.newCard),
            ),
            const ProfileDarkModeItem(),
          ],
        ),
      ],
    );
  }
}
