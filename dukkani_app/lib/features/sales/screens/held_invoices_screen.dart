import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// فواتير معلّقة (03.04).
class HeldInvoicesScreen extends StatelessWidget {
  const HeldInvoicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final held = context.shop.held.value;
    return AppPage(
      title: 'فواتير معلّقة',
      titleSize: 26,
      gap: 12,
      children: [
        BodyText(
          switch (held.length) {
            0 => 'لا توجد فواتير معلّقة',
            1 => 'فاتورة واحدة بانتظار الاستئناف',
            2 => 'فاتورتان بانتظار الاستئناف',
            final count =>
              '${counted(count, 'فاتورة', 'فواتير')} بانتظار الاستئناف',
          },
          size: 14,
          line: 34,
        ),
        const Gap(12),
        for (final invoice in held) ...[_HeldCard(invoice), const Gap(14)],
      ],
    );
  }
}

class _HeldCard extends StatelessWidget {
  const _HeldCard(this.invoice);

  final HeldSale invoice;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 8, 14, 16),
      decoration: BoxDecoration(
        color: colors.card,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'بيع مباشر',
                      style: AppText.medium(
                        17,
                        line: 30,
                        color: colors.textPrimary,
                      ),
                    ),
                    Text(
                      '${counted(invoice.lines.pieces, 'قطعة', 'قطع')} · '
                      '${invoice.time.clock24}',
                      style: AppText.regular(
                        12,
                        line: 25,
                        color: colors.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                pounds(invoice.lines.total - invoice.discount),
                style: AppText.bold(23, line: 42, color: colors.textPrimary),
              ),
            ],
          ),
          const Gap(9),
          Divider(height: 1, color: colors.border),
          const Gap(15),
          Row(
            spacing: 10,
            children: [
              Expanded(
                flex: 7,
                child: AppButton(
                  'استئناف البيع',
                  height: 44,
                  onTap: () {
                    shop.resume(invoice);
                    context.go(
                      shop.oldPrices.isEmpty
                          ? '/sale/manual-filled'
                          : '/sale/draft-prices',
                    );
                  },
                ),
              ),
              Expanded(
                flex: 3,
                child: AppButton.pageDanger(
                  'إلغاء',
                  height: 44,
                  onTap: () =>
                      context.go('/sale/cancel-draft', arguments: invoice),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
