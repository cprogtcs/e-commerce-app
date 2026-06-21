import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/util/app_enums.dart';
import '../../../../core/util/app_helper.dart';
import '../blocs/verification_code_bloc.dart';
import 'button_app_bar.dart';
import 'confirm_code.dart';
import 'massage_timer.dart';
import 'pin_put.dart';
import 'verification_code.dart';

class VerificationCodeView extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  const VerificationCodeView({super.key, required this.formKey});

  @override
  Widget build(BuildContext context) => Form(
        key: formKey,
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: AppHelper.height(context) * 0.02),
              const ButtonAppBar(),
              SizedBox(height: AppHelper.height(context) * 0.05),
              const VerificationCode(),
              SizedBox(height: AppHelper.height(context) * 0.06),
              AppPinPut(
                onChanged: (value) => context.read<VerificationCodeBloc>().add(
                      VerificationCodeChanged(value),
                    ),
              ),
              SizedBox(height: AppHelper.height(context) * 0.04),
              BlocBuilder<VerificationCodeBloc, VerificationCodeState>(
                buildWhen: (p, c) =>
                    p.timerSeconds != c.timerSeconds ||
                    p.canResend != c.canResend,
                builder: (context, state) => MassageTimer(
                  seconds: state.timerSeconds,
                  onResend: state.canResend
                      ? () => context
                          .read<VerificationCodeBloc>()
                          .add(VerificationCodeResendRequested())
                      : null,
                ),
              ),
              SizedBox(height: AppHelper.height(context) * 0.04),
              BlocBuilder<VerificationCodeBloc, VerificationCodeState>(
                buildWhen: (p, c) => p.status != c.status,
                builder: (context, state) {
                  switch (state.status) {
                    case BaseStatus.loading:
                      return const ConfirmCode(isLoading: true);
                    case BaseStatus.initial:
                    case BaseStatus.success:
                    case BaseStatus.error:
                    case BaseStatus.resendSuccess:
                      return ConfirmCode(
                        onPressed: () {
                          if (formKey.currentState!.validate()) {
                            context
                                .read<VerificationCodeBloc>()
                                .add(VerificationCodeSubmitted());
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
