import 'package:ecommerce_app/core/theme/app_colors.dart';
import 'package:ecommerce_app/features/forget_password/presentation/widgets/icon_app_bar.dart';
import 'package:flutter/material.dart';
import '../widgets/forgot_password_text.dart';
import '../widgets/login_text.dart';
import '../widgets/password_text.dart';
import '../widgets/user_name_text.dart';
import '../widgets/user_name_text_field.dart';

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
                iconappbar(),
                const Center(
                  child: Text(
                    "Welcome",
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [const Text("please enter your data to continue")],
                ),
                const SizedBox(height: 200),
                usernametext(),
                const SizedBox(height: 8),
                usernametextfield(usernameController: usernameController),
                const SizedBox(height: 20),
                passwordtext(
                  passwordStrength: passwordStrength,
                  passwordColor: passwordColor,
                ),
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
                SizedBox(height: 40),
                forgotpasswordtext(),
                SizedBox(height: 40),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Remember me",
                      style: TextStyle(color: Color.fromARGB(255, 41, 13, 119)),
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
                Expanded(child: SizedBox()),
                logintext(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
