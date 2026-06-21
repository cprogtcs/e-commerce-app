import 'package:ecommerce_app/core/di/dependency_injection.dart';
import 'package:ecommerce_app/core/theme/app_colors.dart';
import 'package:ecommerce_app/core/widgets/back_button.dart';
import 'package:ecommerce_app/core/widgets/main_scaffold.dart';
import 'package:ecommerce_app/core/widgets/or_divider.dart';
import 'package:ecommerce_app/core/widgets/primary_button.dart';
import 'package:ecommerce_app/core/widgets/social_auth_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/routs.dart';
import '../../../../generated/l10n.dart';
import '../../../login/presentation/blocs/login_bloc.dart';
import '../../../login/presentation/widgets/user_name_text.dart';
import '../blocs/sign_up_bloc.dart';
import '../widgets/already_have_an_account.dart';
import '../widgets/email_address_text.dart';
import '../widgets/enter_email_text.dart';
import '../widgets/enter_password_text.dart';
import '../widgets/enter_user_name_text_feild.dart';
import '../widgets/password_info_text.dart';
import '../widgets/password_strength_bars.dart';
import '../widgets/remember_me_text.dart';
import '../widgets/sign_up_text_button.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<SignUpBloc>(),
      child: MainScaffold(
        authBackdrop: true,
        isResponsive: false,
        body: BlocConsumer<SignUpBloc, SignUpState>(
            listener: (context, state) {
              if (state.isSuccess) {
                context.pushNamed(Routs.login);
              } else if (state.errorMessage != null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(state.errorMessage!),
                    backgroundColor: AppColors.red,
                  ),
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
                      children: [
                        const BackButtonWidget(),
                        const SignUpTextButton(),
                        const SizedBox(height: 25),
                        const UserNameText(),
                        const SizedBox(height: 8),
                        EnterUserNameTextFeild(
                          usernameController: usernameController,
                          onChanged: (value) => context.read<SignUpBloc>().add(
                            SignUpUsernameChanged(value),
                          ),
                        ),
                        const SizedBox(height: 20),
                        PasswordInfoTextWidget(
                          passwordStrength: _mapStrengthToString(
                            context,
                            state.passwordStrength,
                          ),
                          passwordColor: state.passwordColor,
                        ),
                        const SizedBox(height: 8),
                        EnterPasswordText(
                          passwordController: passwordController,
                          onChanged: (value) => context.read<SignUpBloc>().add(
                            SignUpPasswordChanged(value),
                          ),
                        ),
                        const SizedBox(height: 12),
                        PasswordStrengthBars(
                          passwordStrength: state.passwordStrength,
                          passwordColor: state.passwordColor,
                        ),
                        const SizedBox(height: 20),
                        const EmailAddressText(),
                        const SizedBox(height: 8),
                        EnterEmailText(
                          emailController: emailController,
                          onChanged: (value) => context.read<SignUpBloc>().add(
                            SignUpEmailChanged(value),
                          ),
                        ),
                        const SizedBox(height: 15),
                        RememberMeText(
                          isSwitched: state.isRememberMe,
                          onChanged: (value) => context.read<SignUpBloc>().add(
                            SignUpToggleRememberMe(),
                          ),
                        ),
                        const SizedBox(height: 24),
                        OrDivider(label: S.of(context).or_sign_up_with),
                        const SizedBox(height: 14),
                        const SocialAuthRow(),
                        const SizedBox(height: 24),
                        PrimaryButton(
                          label: S.of(context).Sign_up,
                          isLoading: state.isLoading,
                          onPressed: () {
                            if (formKey.currentState!.validate()) {
                              context.read<SignUpBloc>().add(
                                SignUpSubmitted(),
                              );
                            }
                          },
                        ),
                        const SizedBox(height: 15),
                        const AlreadyHaveAnAccount(),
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
