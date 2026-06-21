import 'package:ecommerce_app/core/theme/app_colors.dart';
import 'package:ecommerce_app/core/widgets/main_scaffold.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/routs.dart';
import '../../../../core/util/app_enums.dart';
import '../blocs/forget_password_bloc.dart';
import '../widgets/forgot_password_view.dart';

class ForgotPasswordPage extends StatelessWidget {
  const ForgotPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    final GlobalKey<FormState> formKey = GlobalKey<FormState>();

    return MainScaffold(
      authBackdrop: true,
      body: BlocListener<ForgetPasswordBloc, ForgetPasswordState>(
        listenWhen: (previous, current) => previous.status != current.status,
        listener: (context, state) {
          switch (state.status) {
            case BaseStatus.success:
              context.pushNamed(Routs.verification_code);
              break;
            case BaseStatus.error:
              if (state.errorMessage != null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(state.errorMessage!),
                    backgroundColor: AppColors.red,
                  ),
                );
              }
              break;
            default:
              break;
          }
        },
        child: ForgotPasswordView(formKey: formKey),
      ),
    );
  }
}
