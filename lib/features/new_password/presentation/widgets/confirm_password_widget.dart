import 'package:flutter/material.dart';
import '../../../../core/widgets/section_caption.dart';
import '../../../../generated/l10n.dart';

class ConfirmPasswordwidget extends StatelessWidget {
  const ConfirmPasswordwidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) => Align(
        alignment: Alignment.centerLeft,
        child: SectionCaption(S.of(context).confirm_Password),
      );
}
