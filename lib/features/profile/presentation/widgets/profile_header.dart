import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/grouped_card.dart';
import '../../../../generated/l10n.dart';
import '../blocs/profile_bloc.dart';
import 'profile_tile_gradients.dart';

class ProfileHeader extends StatelessWidget {
  final ProfileInfo profile;

  const ProfileHeader({super.key, required this.profile});

  @override
  Widget build(BuildContext context) {
    return GroupedCard(
      radius: 18,
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Container(
            width: 58,
            height: 58,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: ProfileTileGradients.avatar,
            ),
            child: const Icon(
              Icons.person,
              color: AppColors.background,
              size: 30,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  profile.name,
                  style: AppTextStyles.body.copyWith(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    if (profile.isVerified) ...[
                      const Icon(
                        Icons.verified,
                        size: 16,
                        color: AppColors.green,
                      ),
                      const SizedBox(width: 4),
                    ],
                    Text(
                      S.of(context).verified_profile,
                      style: AppTextStyles.bodyMuted
                          .copyWith(color: AppColors.green),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const Icon(
            Icons.chevron_right,
            color: AppColors.textSecondary,
            size: 22,
          ),
        ],
      ),
    );
  }
}
