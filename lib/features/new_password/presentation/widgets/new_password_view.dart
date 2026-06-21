import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/util/app_helper.dart';
import '../../../../core/widgets/back_button.dart';
import '../blocs/new_password_bloc.dart';
import 'confirm_password_text_field.dart';
import 'confirm_password_widget.dart';
import 'password_text_widget_field.dart';
import 'please_write_your_new_password.dart';
import 'reset_password_button.dart';
import 'text_field.dart';
import 'text_new_password_widget.dart';

/// Warm auth-backdrop layout for the New Password screen: back chevron, title
/// and subtitle, two glass password fields (with strength + match indicators),
/// and the gradient Reset Password button.
class NewPasswordView extends StatelessWidget {
  const NewPasswordView({
    super.key,
    required this.formKey,
    required this.passwordController,
    required this.confirmPasswordController,
    required this.passwordStrength,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController passwordController;
  final TextEditingController confirmPasswordController;
  final String passwordStrength;

  @override
  Widget build(BuildContext context) {
    final NewPasswordState state = context.watch<NewPasswordBloc>().state;
    final bool isMatch = state.confirmPassword.isNotEmpty &&
        state.password == state.confirmPassword;

    return Form(
      key: formKey,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const BackButtonWidget(),
            SizedBox(height: AppHelper.height(context) * 0.03),
            const TextNewPasswordWidget(),
            SizedBox(height: AppHelper.height(context) * 0.01),
            const PleaseWriteYourNewPassword(),
            SizedBox(height: AppHelper.height(context) * 0.05),
            PasswordTextWidgetField(
              passwordStrength: passwordStrength,
              passwordColor: state.passwordColor,
            ),
            SizedBox(height: AppHelper.height(context) * 0.01),
            NewPasswordTextField(
              passwordController: passwordController,
              onChanged: (value) =>
                  context.read<NewPasswordBloc>().add(NewPasswordChanged(value)),
            ),
            SizedBox(height: AppHelper.height(context) * 0.025),
            const ConfirmPasswordwidget(),
            SizedBox(height: AppHelper.height(context) * 0.01),
            ConfirmPasswordTextField(
              confirmPasswordController: confirmPasswordController,
              isMatch: isMatch,
              onChanged: (value) => context
                  .read<NewPasswordBloc>()
                  .add(NewPasswordConfirmChanged(value)),
            ),
            SizedBox(height: AppHelper.height(context) * 0.05),
            ResetPasswordButton(
              onPressed: state.isLoading
                  ? null
                  : () {
                      if (formKey.currentState!.validate()) {
                        context
                            .read<NewPasswordBloc>()
                            .add(NewPasswordSubmitted());
                      }
                    },
            ),
            SizedBox(height: AppHelper.height(context) * 0.02),
          ],
        ),
      ),
    );
  }
}
