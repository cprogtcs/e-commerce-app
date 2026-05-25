import 'package:ecommerce_app/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/routs.dart';
import '../../../../core/widgets/app_text_form_field.dart';
import '../../../login/presentation/widgets/password_text.dart';
import '../../../login/presentation/widgets/user_name_text.dart';
import '../widgets/email_address_text.dart';
import '../widgets/enter_email_text.dart';
import '../widgets/login_button.dart';
import '../widgets/sign_up_text.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final TextEditingController usernameController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();

  final TextEditingController emailController = TextEditingController();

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
                loginbutton(),
                const Center(
                  child: Text(
                    "Sign up",
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 25),
                usernametext(),
                const SizedBox(height: 8),
                AppTextFormField(
                  controller: usernameController,
                  hintText: "Enter username",
                ),
                const SizedBox(height: 20),
                passwordtext(passwordStrength: passwordStrength, passwordColor: passwordColor),
                const SizedBox(height: 8),
                TextField(
                  controller: passwordController,
                  obscureText: true,
                  onChanged: (value) {
                    setState(() {
                      checkPasswordStrength(value);
                    });
                  },
                  decoration: InputDecoration(
                    hintText: "Enter password",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                emailaddresstext(),
                const SizedBox(height: 8),

                //enteremailtext

                enteremailtext(emailController: emailController),

                const SizedBox(height: 15),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Remember me",
                      style: TextStyle(color: Color.fromARGB(255, 36, 18, 117)),
                    ),

                    Switch(
                      activeColor: const Color.fromARGB(255, 2, 201, 9),
                      value: isSwitched,

                      onChanged: (value) {
                        setState(() {
                          isSwitched = value;
                        });
                      },
                    ),
                  ],
                ),
                const Spacer(),
                signuptext(),
                const SizedBox(height: 15),
                //login button
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Already have an account?"),

                    TextButton(
                      onPressed: () {
                        context.pushNamed(Routs.login);
                      },

                      child: const Text("Login"),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
