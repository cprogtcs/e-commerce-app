import 'package:ecommerce_app/generated/assets.dart';
import 'package:flutter/material.dart';
import '../widgets/confirm_mail.dart';
import '../widgets/icon_app_bar.dart';
import '../widgets/text_field_emil.dart';
import '../widgets/type_email_address.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final TextEditingController emailController = TextEditingController();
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
                iconappbar(),
                const Center(
                  child: Text(
                    "Forgot Password",
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 20),
                Center(child: Image.asset((Assets.assetsObject))),
                SizedBox(height: 150),
                typeemailaddress(),
                const SizedBox(height: 8),
                textfeildemail(emailController: emailController),
                Expanded(child: SizedBox()),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [const Text("please write your email")],
                ),
                confirmmail(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
