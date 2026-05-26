import 'package:ecommerce_app/core/theme/app_colors.dart';
import 'package:ecommerce_app/features/forget_password/presentation/widgets/icon_app_bar.dart';
import 'package:flutter/material.dart';
import '../widgets/enter_password_controller_widget.dart';
import '../widgets/forgot_password_text.dart';
import '../widgets/login_text.dart';
import '../widgets/password_text_widget.dart';
import '../widgets/please_enter_your_data_to_continue.dart';
import '../widgets/remember_me_text_widget.dart';
import '../widgets/user_name_text.dart';
import '../widgets/user_name_text_field.dart';
import '../widgets/welcome_text_app_bar_widget.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController usernameController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();

  bool isSwitched = false;

  String passwordStrength = "";

  Color passwordColor = Colors.red;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void checkPasswordStrength(String password) {
    if (password.length < 6) {
      passwordStrength = "weak";
      passwordColor = AppColors.red;
    } else if (password.length < 10) {
      passwordStrength = "normal";
      passwordColor = AppColors.yellow;
    } else {
      passwordStrength = "strong";
      passwordColor = AppColors.green;
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Form(
          key: formKey,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                IconAppBar(),
                WelcomeTextAppBarWidget(),
                PleaseEnterYourDataToContinue(),
                const SizedBox(height: 200),
                UserNameText(),
                const SizedBox(height: 8),
                usernametextfield(usernameController: usernameController),
                const SizedBox(height: 20),
                PasswordTextWidgetColorAndStrength(
                  passwordStrength: passwordStrength,
                  passwordColor: passwordColor,
                ),
                const SizedBox(height: 8),
                EnterPasswordControllerWidget(
                  passwordController: passwordController,
                ),
                SizedBox(height: 40),
                ForgotPasswordText(),
                SizedBox(height: 40),
                RememberMeTextWidget(isSwitched: isSwitched),
                Expanded(child: SizedBox()),
                LoginText(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
