import 'package:ecommerce_app/features/new_password/presentation/widgets/password_text_widget_field.dart';
import 'package:flutter/material.dart';
import '../../../../core/widgets/back_button.dart';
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
                BackButtonWidget(),
                TextNewPasswordWidget(),
                const SizedBox(height: 240),
                PasswordTextWidgetField(
                  passwordStrength: "Weak",
                  passwordColor: Colors.red,
                ),
                const SizedBox(height: 8),
                textfield(passwordController: passwordController),
                const SizedBox(height: 20),
                ConfirmPasswordwidget(),
                const SizedBox(height: 8),
                ConfirmPasswordTextField(
                confirmPasswordController: confirmPasswordController,
                ),
                Expanded(child: SizedBox()),
                PleaseWriteYourNewPassword(),
                const ResetPasswordButton(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
