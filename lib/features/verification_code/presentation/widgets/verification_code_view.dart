import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/util/app_enums.dart';
import '../../../../core/util/app_helper.dart';
import '../../../../generated/assets.dart';
import '../blocs/verification_code_bloc.dart';
import 'button_app_bar.dart';
import 'confirm_code.dart';
import 'massage_timer.dart';
import 'pin_put.dart';
import 'verification_code.dart';

class VerificationCodeView extends StatefulWidget {
  final GlobalKey<FormState> formKey;
  const VerificationCodeView({super.key, required this.formKey});

  @override
  State<VerificationCodeView> createState() => _VerificationCodeViewState();
}

class _VerificationCodeViewState extends State<VerificationCodeView> {
  @override
  Widget build(BuildContext context) => Form(
        key: widget.formKey,
        child: SingleChildScrollView(
          child: Column(
            children: [
              const ButtonAppBar(),
              const SizedBox(height: 20),
              const VerificationCode(),
              SizedBox(height: AppHelper.height(context) * 0.1),
              Center(child: Image.asset(Assets.assetsObject)),
              const SizedBox(height: 60),
              AppPinPut(
                onChanged: (value) => context.read<VerificationCodeBloc>().add(
                      VerificationCodeChanged(value),
                    ),
              ),
              const SizedBox(height: 40),
              BlocBuilder<VerificationCodeBloc, VerificationCodeState>(
                buildWhen: (p, c) =>
                    p.timerSeconds != c.timerSeconds || p.canResend != c.canResend,
                builder: (context, state) => MassageTimer(
                  seconds: state.timerSeconds,
                  onResend: state.canResend
                      ? () => context
                          .read<VerificationCodeBloc>()
                          .add(VerificationCodeResendRequested())
                      : null,
                ),
              ),
              const SizedBox(height: 20),
              BlocBuilder<VerificationCodeBloc, VerificationCodeState>(
                buildWhen: (p, c) => p.status != c.status,
                builder: (context, state) {
                  switch (state.status) {
                    case BaseStatus.loading:
                      return const Center(child: CircularProgressIndicator());
                    case BaseStatus.initial:
                    case BaseStatus.success:
                    case BaseStatus.error:
                    case BaseStatus.resendSuccess:
                      return ConfirmCode(
                        onPressed: () {
                          if (widget.formKey.currentState!.validate()) {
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
