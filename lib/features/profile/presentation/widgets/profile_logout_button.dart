import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/grouped_card.dart';
import '../../../../generated/l10n.dart';
import '../blocs/profile_bloc.dart';

class ProfileLogoutButton extends StatelessWidget {
  const ProfileLogoutButton({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => context.read<ProfileBloc>().add(const LogoutPressed()),
      borderRadius: BorderRadius.circular(15),
      child: GroupedCard(
        radius: 15,
        padding: const EdgeInsets.symmetric(vertical: 14),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.logout, color: AppColors.red, size: 20),
            const SizedBox(width: 8),
            Text(
              S.of(context).logout,
              style: AppTextStyles.body.copyWith(color: AppColors.red),
            ),
          ],
        ),
      ),
    );
  }
}
