import 'package:flutter/material.dart';

import '../../generated/l10n.dart';

class SearchWidget extends StatelessWidget {
  const SearchWidget({super.key});

  @override
  Widget build(BuildContext context) => TextField(
        decoration: InputDecoration(
          hintText: S.of(context).search,
          prefixIcon: const Icon(Icons.search),
        ),
      );
}
