import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/routs.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../generated/l10n.dart';

class AddToCartButton extends StatelessWidget {
  const AddToCartButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) => PrimaryButton(
        label: S.of(context).add_to_cart,
        onPressed: () => context.pushNamed(Routs.reviews),
      );
}
