import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/util/app_enums.dart';
import '../../../../core/util/app_helper.dart';
import '../../../../generated/l10n.dart';
import '../blocs/login_bloc.dart';
import 'enter_password_controller_widget.dart';
import 'forgot_password_text.dart';
import 'icon_app_bar.dart';
import 'login_text.dart';
import 'password_text_widget.dart';
import 'please_enter_your_data_to_continue.dart';
import 'remember_me_text_widget.dart';
import 'user_name_text.dart';
import 'user_name_text_field.dart';
import 'welcome_text_app_bar_widget.dart';

class LoginView extends StatefulWidget {
  final GlobalKey<FormState> formKey;
  const LoginView({super.key, required this.formKey});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Form(
        key: widget.formKey,
        child: SingleChildScrollView(
          child: Column(
            children: [
              const IconAppBar(),
              const WelcomeTextAppBarWidget(),
              const PleaseEnterYourDataToContinue(),
              SizedBox(height: AppHelper.height(context) * 0.05),
              const UserNameText(),
              const SizedBox(height: 8),
              usernametextfield(
                usernameController: usernameController,
                onChanged: (value) => context.read<LoginBloc>().add(LoginUsernameChanged(value)),
              ),
              const SizedBox(height: 20),
              BlocBuilder<LoginBloc, LoginState>(
                buildWhen: (p, c) => p.passwordStrength != c.passwordStrength || p.passwordColor != c.passwordColor,
                builder: (context, state) => PasswordTextWidgetColorAndStrength(
                  passwordStrength: _mapStrengthToString(context, state.passwordStrength),
                  passwordColor: state.passwordColor,
                ),
              ),
              const SizedBox(height: 8),
              EnterPasswordControllerWidget(
                passwordController: passwordController,
                onChanged: (value) => context.read<LoginBloc>().add(LoginPasswordChanged(value)),
              ),
              const SizedBox(height: 40),
              const ForgotPasswordText(),
              const SizedBox(height: 40),
              BlocBuilder<LoginBloc, LoginState>(
                buildWhen: (p, c) => p.isRememberMe != c.isRememberMe,
                builder: (context, state) => RememberMeTextWidget(
                  isSwitched: state.isRememberMe,
                  onChanged: (value) => context.read<LoginBloc>().add(LoginToggleRememberMe()),
                ),
              ),
              const SizedBox(height: 40),
              BlocBuilder<LoginBloc, LoginState>(
                builder: (context, state) {
                  switch (state.status) {
                    case BaseStatus.loading:
                      return const CircularProgressIndicator();
                    case BaseStatus.initial:
                    case BaseStatus.success:
                    case BaseStatus.error:
                    case BaseStatus.resendSuccess:
                      return LoginText(
                        onPressed: () {
                          if (widget.formKey.currentState!.validate()) {
                            context.read<LoginBloc>().add(LoginSubmitted());
                          }
                        },
                      );
                  }
                },
              ),
            ],
          ),
        ),
      );

  String _mapStrengthToString(BuildContext context, PasswordStrength strength) {
    switch (strength) {
      case PasswordStrength.weak:
        return S.of(context).weak;
      case PasswordStrength.normal:
        return S.of(context).normal;
      case PasswordStrength.strong:
        return S.of(context).strong;
      case PasswordStrength.none:
      default:
        return "";
    }
  }
}
