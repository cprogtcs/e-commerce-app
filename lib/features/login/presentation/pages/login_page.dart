import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/di/dependency_injection.dart';
import '../../../../core/router/routs.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/util/app_enums.dart';
import '../../../../core/util/app_extensions.dart';
import '../../../../core/widgets/main_scaffold.dart';
import '../blocs/login_bloc.dart';
import '../widgets/login_view.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final GlobalKey<FormState> formKey = GlobalKey<FormState>();

    return BlocProvider(
      create: (context) => getIt<LoginBloc>(),
      child: MainScaffold(
        authBackdrop: true,
        body: BlocListener<LoginBloc, LoginState>(
          listenWhen: (previous, current) => previous.status != current.status,
          listener: (context, state) {
            switch (state.status) {
              case BaseStatus.success:
                context.pushByNamed(Routs.home);
                break;
              case BaseStatus.error:
                if (state.errorMessage != null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(state.errorMessage!),
                      backgroundColor: AppColors.red,
                    ),
                  );
                }
                break;
              default:
                break;
            }
          },
          child: LoginView(formKey: formKey),
        ),
      ),
    );
  }
}
