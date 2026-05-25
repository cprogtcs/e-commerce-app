import 'package:flutter/material.dart';
import '../widgets/back_button.dart';
import '../widgets/confirm_password_text_field.dart';
import '../widgets/reset_password_button.dart';
import '../widgets/text_field.dart';

class NewPasswordPage extends StatefulWidget {
  const NewPasswordPage({super.key});

  @override
  State<NewPasswordPage> createState() => _NewPasswordPageState();
}

class _NewPasswordPageState extends State<NewPasswordPage> {
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Form(
          key: formKey,
          child: Padding(
            padding: const EdgeInsetsGeometry.all(16),
            child: Column(
              children: [
                backbutton(),
                const Center(
                  child: Text(
                    "New password",
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 240),
                const Align(
                  alignment: AlignmentGeometry.bottomLeft,
                  child: Text(
                    "password",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 8),
                textfield(passwordController: passwordController),
                const SizedBox(height: 20),
                const Align(
                  alignment: AlignmentGeometry.bottomLeft,
                  child: Text(
                    "confirm password",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 8),
                confirmpasswordtextfield(
                  confirmPasswordController: confirmPasswordController,
                ),
                Expanded(child: SizedBox()),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [const Text("please write your new password")],
                ),
                const resetpasswordbutton(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
