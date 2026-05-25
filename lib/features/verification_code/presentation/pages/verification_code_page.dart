import 'package:ecommerce_app/features/verification_code/presentation/widgets/pin_put.dart';
import 'package:ecommerce_app/generated/assets.dart';
import 'package:flutter/material.dart';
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
        child: Form(
          key: formKey,
          child: Padding(
            padding: const EdgeInsetsGeometry.all(16),
            child: Column(
              children: [
                buttonappbar(),
                const SizedBox(height: 20),
                verificationcode(),
                const SizedBox(height: 100),
                Center(child: Image.asset((Assets.assetsObject))),
                const SizedBox(height: 60),
                AppPinPut(),
                Expanded(child: SizedBox()),
                massagetimer(),
                confirmcode(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
