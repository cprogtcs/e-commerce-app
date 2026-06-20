import 'package:flutter/material.dart';

import '../../../../generated/l10n.dart';
import 'home_section_header_widget.dart';

class ChooseBrandTopBarRowWidget extends StatelessWidget {
  const ChooseBrandTopBarRowWidget({super.key});

  @override
  Widget build(BuildContext context) => HomeSectionHeaderWidget(
        title: S.of(context).choose_brand,
        onViewAll: () {},
      );
}
