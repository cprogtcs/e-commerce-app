import 'package:flutter/material.dart';
import '../../../../core/theme/context_colors.dart';
import '../../../../core/widgets/grouped_card.dart';
import '../../../../core/widgets/section_caption.dart';
import '../../../../generated/l10n.dart';
import 'order_info_row.dart';

class OrderInfoSection extends StatelessWidget {
  const OrderInfoSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionCaption(S.of(context).order_info),
        GroupedCard(
          child: Column(
            children: [
              OrderInfoRow(label: S.of(context).subtotal, value: "\$110"),
              const SizedBox(height: 12),
              OrderInfoRow(label: S.of(context).shipping_cost, value: "\$10"),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Divider(color: context.hairline, height: 1),
              ),
              OrderInfoRow(
                label: S.of(context).total,
                value: "\$120",
                isTotal: true,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
