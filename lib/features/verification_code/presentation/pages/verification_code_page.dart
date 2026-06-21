import 'package:ecommerce_app/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/util/app_extensions.dart';
import '../../../../core/router/routs.dart';
import '../../../../core/util/app_enums.dart';
import '../../../../core/widgets/main_scaffold.dart';
import '../blocs/verification_code_bloc.dart';
import '../widgets/verification_code_view.dart';

class VerificationCodePage extends StatelessWidget {
  const VerificationCodePage({super.key});

  @override
  Widget build(BuildContext context) {
    final GlobalKey<FormState> formKey = GlobalKey<FormState>();
    return MainScaffold(
      authBackdrop: true,
      body: BlocListener<VerificationCodeBloc, VerificationCodeState>(
        listener: (context, state) {
          if (state.status == BaseStatus.success) {
            context.pushByNamed(Routs.new_password);
          } else if (state.errorMessage != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.errorMessage!),
                backgroundColor: AppColors.red,
              ),
            );
          }
        },
        child: VerificationCodeView(formKey: formKey),
      ),
    );
  }
}
