import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../generated/l10n.dart';
import '../blocs/profile_bloc.dart';
import 'profile_settings_section.dart';
import 'profile_settings_tile.dart';

class ProfileLogoutButton extends StatelessWidget {
  const ProfileLogoutButton({super.key});

  @override
  Widget build(BuildContext context) {
    return ProfileSettingsSection(
      tiles: [
        ProfileSettingsTile(
          icon: Icons.logout,
          iconColor: AppColors.red,
          title: S.of(context).logout,
          titleColor: AppColors.red,
          trailing: const SizedBox.shrink(),
          onTap: () =>
              context.read<ProfileBloc>().add(const LogoutPressed()),
        ),
      ],
    );
  }
}
