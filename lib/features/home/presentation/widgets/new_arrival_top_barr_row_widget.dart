import 'package:flutter/material.dart';

import '../../../../generated/l10n.dart';
import 'home_section_header_widget.dart';

class NewArrivalTopBarRowWidget extends StatelessWidget {
  const NewArrivalTopBarRowWidget({super.key});

  @override
  Widget build(BuildContext context) => HomeSectionHeaderWidget(
        title: S.of(context).new_arrival,
        onViewAll: () {},
      );
}
