import 'package:ecommerce_app/core/theme/app_colors.dart';
import 'package:ecommerce_app/features/login/presentation/blocs/login_bloc.dart';
import 'package:ecommerce_app/features/new_password/presentation/widgets/password_text_widget_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/routs.dart';
import '../../../../core/widgets/back_button.dart';
import '../../../../generated/l10n.dart';
import '../blocs/new_password_bloc.dart';
import '../widgets/confirm_password_text_field.dart';
import '../widgets/confirm_password_widget.dart';
import '../widgets/please_write_your_new_password.dart';
import '../widgets/reset_password_button.dart';
import '../widgets/text_field.dart';
import '../widgets/text_new_password_widget.dart';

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
    return Scaffold(
      body: SafeArea(
        child: BlocConsumer<NewPasswordBloc, NewPasswordState>(
          listener: (context, state) {
            if (state.isSuccess) {
              context.pushNamed(Routs.home);
            } else if (state.errorMessage != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.errorMessage!), backgroundColor: AppColors.red),
              );
            }
          },
          builder: (context, state) {
            return Form(
              key: formKey,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const BackButtonWidget(),
                      const SizedBox(height: 24),
                      const TextNewPasswordWidget(),
                      const SizedBox(height: 8),
                      const PleaseWriteYourNewPassword(),
                      const SizedBox(height: 40),
                      PasswordTextWidgetField(
                        passwordStrength: _mapStrengthToString(context, state.passwordStrength),
                        passwordColor: state.passwordColor,
                      ),
                      const SizedBox(height: 8),
                      textfield(
                        passwordController: passwordController,
                        onChanged: (value) => context.read<NewPasswordBloc>().add(NewPasswordChanged(value)),
                      ),
                      const SizedBox(height: 20),
                      const ConfirmPasswordwidget(),
                      const SizedBox(height: 8),
                      ConfirmPasswordTextField(
                        confirmPasswordController: confirmPasswordController,
                        onChanged: (value) => context.read<NewPasswordBloc>().add(NewPasswordConfirmChanged(value)),
                      ),
                      const SizedBox(height: 40),
                      ResetPasswordButton(
                        onPressed: state.isLoading
                            ? null
                            : () {
                                if (formKey.currentState!.validate()) {
                                  context.read<NewPasswordBloc>().add(NewPasswordSubmitted());
                                }
                              },
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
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
