import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import 'profile_gradient_icon_tile.dart';

/// A single iOS-style settings row: a 29x29 gradient icon tile, a label and an
/// optional trailing widget (chevron by default).
///
/// Used inside a [ProfileSettingsSection] to compose the settings list, keeping
/// every row visually identical without repeating the tree.
class ProfileSettingsTile extends StatelessWidget {
  final IconData icon;
  final Gradient iconGradient;
  final String title;
  final Color? titleColor;
  final Widget? trailing;
  final VoidCallback? onTap;

  const ProfileSettingsTile({
    super.key,
    required this.icon,
    required this.iconGradient,
    required this.title,
    this.titleColor,
    this.trailing,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) => InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Row(
            children: [
              ProfileGradientIconTile(gradient: iconGradient, icon: icon),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  title,
                  style: titleColor == null
                      ? AppTextStyles.body
                      : AppTextStyles.body.copyWith(color: titleColor),
                ),
              ),
              trailing ??
                  const Icon(
                    Icons.chevron_right,
                    color: AppColors.textSecondary,
                    size: 22,
                  ),
            ],
          ),
        ),
      );
}
