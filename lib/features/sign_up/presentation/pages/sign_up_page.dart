import 'package:ecommerce_app/core/theme/app_colors.dart';
import 'package:ecommerce_app/core/widgets/back_button.dart';
import 'package:flutter/material.dart';
import '../../../login/presentation/widgets/user_name_text.dart';
import '../widgets/already_have_an_account.dart';
import '../widgets/email_address_text.dart';
import '../widgets/enter_email_text.dart';
import '../widgets/enter_password_text.dart';
import '../widgets/enter_user_name_text_feild.dart';
import '../widgets/password_info_text.dart';
import '../widgets/remember_me_text.dart';
import '../widgets/sign_up_text.dart';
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
                BackButtonWidget(),
                SignUpTextButton(),
                const SizedBox(height: 25),
                UserNameText(),
                const SizedBox(height: 8),
                EnterUserNameTextFeild(usernameController: usernameController),
                const SizedBox(height: 20),
                PasswordInfoTextWidget(passwordStrength: passwordStrength, passwordColor: passwordColor),
                const SizedBox(height: 8),
                EnterPasswordText(passwordController: passwordController),
                const SizedBox(height: 20),
                EmailAddressText(),
                const SizedBox(height: 8),
                EnterEmailText(emailController: emailController),
                const SizedBox(height: 15),
                RememberMeText(),
                const Spacer(),
                SignUpText(),
                const SizedBox(height: 15),
                AlreadyHaveAnAccount(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
