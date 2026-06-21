import 'package:flutter/material.dart';
import '../../../../core/theme/context_colors.dart';
import '../../../../core/widgets/grouped_card.dart';

/// A grouped glass card wrapping a list of [ProfileSettingsTile]s, separated by
/// iOS hairlines inset past the icon tile. Centralizes the divider-insertion
/// logic so feature widgets stay declarative.
class ProfileSettingsSection extends StatelessWidget {
  final List<Widget> tiles;

  const ProfileSettingsSection({super.key, required this.tiles});

  @override
  Widget build(BuildContext context) {
    final List<Widget> rows = [];
    for (var i = 0; i < tiles.length; i++) {
      rows.add(tiles[i]);
      if (i != tiles.length - 1) {
        rows.add(
          Divider(
            color: context.hairline,
            height: 1,
            thickness: 0.5,
            indent: 43,
          ),
        );
      }
    }
    return GroupedCard(
      radius: 15,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
      child: Column(children: rows),
    );
  }
}
