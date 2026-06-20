import 'package:flutter/material.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../generated/l10n.dart';

class SubmitReviewButton extends StatelessWidget {
  final VoidCallback onPressed;
  const SubmitReviewButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) => PrimaryButton(
        label: S.of(context).submit_review,
        onPressed:() {
          onPressed();
        },
      );
}
