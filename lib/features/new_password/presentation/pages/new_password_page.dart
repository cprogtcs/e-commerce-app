import 'package:ecommerce_app/core/theme/app_colors.dart';
import 'package:ecommerce_app/features/login/presentation/blocs/login_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/routs.dart';
import '../../../../core/widgets/main_scaffold.dart';
import '../../../../generated/l10n.dart';
import '../blocs/new_password_bloc.dart';
import '../widgets/new_password_view.dart';

class NewPasswordPage extends StatefulWidget {
  const NewPasswordPage({super.key});

  @override
  State<NewPasswordPage> createState() => _NewPasswordPageState();
}

class _NewPasswordPageState extends State<NewPasswordPage> {
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MainScaffold(
      authBackdrop: true,
      body: BlocConsumer<NewPasswordBloc, NewPasswordState>(
        listener: (context, state) {
          if (state.isSuccess) {
            context.pushNamed(Routs.home);
          } else if (state.errorMessage != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.errorMessage!), backgroundColor: AppColors.red),
            );
          }
        },
        builder: (context, state) => NewPasswordView(
          formKey: formKey,
          passwordController: passwordController,
          confirmPasswordController: confirmPasswordController,
          passwordStrength: _mapStrengthToString(context, state.passwordStrength),
        ),
      ),
    );
  }

  String _mapStrengthToString(BuildContext context, PasswordStrength strength) {
    switch (strength) {
      case PasswordStrength.weak:
        return S.of(context).weak;
      case PasswordStrength.normal:
        return S.of(context).normal;
      case PasswordStrength.strong:
        return S.of(context).strong;
      case PasswordStrength.none:
        return "";
    }
  }
}
