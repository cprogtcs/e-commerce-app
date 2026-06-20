import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/router/routs.dart';
import '../../../../core/theme/context_colors.dart';
import '../../../../core/util/app_extensions.dart';
import '../../../../core/widgets/main_scaffold.dart';
import '../blocs/profile_bloc.dart';
import '../widgets/profile_view.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProfileBloc()..add(const ProfileStarted()),
      child: BlocListener<ProfileBloc, ProfileState>(
        listenWhen: (previous, current) =>
            previous.isLoggedOut != current.isLoggedOut,
        listener: (context, state) {
          if (state.isLoggedOut) {
            context.goByName(Routs.login);
          }
        },
        child: MainScaffold(
          backgroundColor: context.groupedSurface,
          body: const ProfileView(),
        ),
      ),
    );
  }
}
