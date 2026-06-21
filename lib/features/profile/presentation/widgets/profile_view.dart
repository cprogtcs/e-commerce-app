import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/util/app_enums.dart';
import '../../../../core/util/app_helper.dart';
import '../../../../generated/l10n.dart';
import '../blocs/profile_bloc.dart';
import 'profile_header.dart';
import 'profile_logout_button.dart';
import 'profile_menu_list.dart';
import 'profile_top_bar.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileBloc, ProfileState>(
      builder: (context, state) {
        switch (state.status) {
          case BaseStatus.error:
            return Center(child: Text(state.errorMessage ?? S.of(context).error));
          case BaseStatus.success:
            final profile = state.profile;
            if (profile == null) {
              return const SizedBox.shrink();
            }
            final double gap = AppHelper.height(context) * 0.025;
            return ListView(
              padding: EdgeInsets.symmetric(
                vertical: AppHelper.height(context) * 0.02,
              ),
              children: [
                const ProfileTopBar(),
                SizedBox(height: gap),
                ProfileHeader(profile: profile),
                SizedBox(height: gap),
                const ProfileMenuList(),
                SizedBox(height: gap),
                const ProfileLogoutButton(),
                SizedBox(height: gap),
              ],
            );
          default:
            return const Center(child: CircularProgressIndicator());
        }
      },
    );
  }
}
