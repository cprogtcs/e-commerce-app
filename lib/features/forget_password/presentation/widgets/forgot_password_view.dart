import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/util/app_enums.dart';
import '../../../../core/util/app_helper.dart';
import '../../../../generated/assets.dart';
import '../blocs/forget_password_bloc.dart';
import 'confirm_mail.dart';
import 'forgot_password_widget.dart';
import 'icon_app_bar.dart';
import 'please_write_your_email.dart';
import 'text_field_emil.dart';
import 'type_email_address.dart';

class ForgotPasswordView extends StatefulWidget {
  final GlobalKey<FormState> formKey;
  const ForgotPasswordView({super.key, required this.formKey});

  @override
  State<ForgotPasswordView> createState() => _ForgotPasswordViewState();
}

class _ForgotPasswordViewState extends State<ForgotPasswordView> {
  final TextEditingController emailController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Form(
        key: widget.formKey,
        child: SingleChildScrollView(
          child: Column(
            children: [
              const IconAppBar(),
              const ForgotPasswordWidget(),
              const SizedBox(height: 20),
              Center(child: Image.asset(Assets.assetsObject)),
              SizedBox(height: AppHelper.height(context) * 0.1),
              const TypeEmailAddress(),
              const SizedBox(height: 8),
              TextFieldEmil(
                emailController: emailController,
                onChanged: (value) => context.read<ForgetPasswordBloc>().add(ForgetPasswordEmailChanged(value)),
              ),
              const SizedBox(height: 40),
              const PleaseWriteYourEmail(),
              const SizedBox(height: 20),
              BlocBuilder<ForgetPasswordBloc, ForgetPasswordState>(
                builder: (context, state) {
                  switch (state.status) {
                    case BaseStatus.loading:
                      return const Center(child: CircularProgressIndicator());
                    case BaseStatus.initial:
                    case BaseStatus.success:
                    case BaseStatus.error:
                    case BaseStatus.resendSuccess:
                      return ConfirmMail(
                        onPressed: () {
                          if (widget.formKey.currentState!.validate()) {
                            context.read<ForgetPasswordBloc>().add(ForgetPasswordSubmitted());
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
}
