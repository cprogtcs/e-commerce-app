import 'package:ecommerce_app/core/theme/app_colors.dart';
import 'package:ecommerce_app/features/verification_code/presentation/widgets/pin_put.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/routs.dart';
import '../../../../core/util/app_enums.dart';
import '../blocs/verification_code_bloc.dart';
import '../widgets/button_app_bar.dart';
import '../widgets/confirm_code.dart';
import '../widgets/massage_timer.dart';
import '../widgets/verification_code.dart';

class VerificationCodePage extends StatefulWidget {
  const VerificationCodePage({super.key});

  @override
  State<VerificationCodePage> createState() => _VerificationCodePageState();
}

class _VerificationCodePageState extends State<VerificationCodePage> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocConsumer<VerificationCodeBloc, VerificationCodeState>(
          listener: (context, state) {
            if (state.status == BaseStatus.success) {
              context.pushNamed(Routs.new_password);
            } else if (state.errorMessage != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.errorMessage!),
                  backgroundColor: AppColors.red,
                ),
              );
            }
          },
          builder: (context, state) {
            return Form(
              key: formKey,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      const ButtonAppBar(),
                      const SizedBox(height: 40),
                      const VerificationCode(),
                      const SizedBox(height: 48),
                      AppPinPut(
                        onChanged: (value) => context
                            .read<VerificationCodeBloc>()
                            .add(VerificationCodeChanged(value)),
                      ),
                      const SizedBox(height: 40),
                      MassageTimer(
                        seconds: state.timerSeconds,
                        onResend: state.canResend
                            ? () => context.read<VerificationCodeBloc>().add(
                                VerificationCodeResendRequested(),
                              )
                            : null,
                      ),
                      const SizedBox(height: 32),
                      switch (state.status) {
                        BaseStatus.loading => const ConfirmCode(
                            isLoading: true,
                          ),
                        BaseStatus.initial ||
                        BaseStatus.success ||
                        BaseStatus.error ||
                        BaseStatus.resendSuccess =>
                          ConfirmCode(
                            onPressed: () {
                              if (formKey.currentState!.validate()) {
                                context.read<VerificationCodeBloc>().add(
                                  VerificationCodeSubmitted(),
                                );
                              }
                            },
                          ),
                      },
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
