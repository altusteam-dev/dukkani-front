import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// مستحقات الشراء (05.04).
class PurchaseDuesScreen extends StatelessWidget {
  const PurchaseDuesScreen({super.key});

  @override
  Widget build(BuildContext context) => AppPage(
    title: 'المستحقات',
    titleSize: 26,
    children: [
      const _DuesSummary(),
      const Gap(20),
      if (context.shop.unpaidPurchases.isEmpty)
        const BodyText('لا توجد مستحقات', center: true, line: 48),
      for (final due in context.shop.unpaidPurchases) ...[
        _DueCard(due),
        const Gap(14),
      ],
    ],
  );
}

class _DuesSummary extends StatelessWidget {
  const _DuesSummary();

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final count = context.shop.unpaidPurchases.length;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: colors.summary,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'إجمالي المبالغ المستحقة',
            style: AppText.regular(14, line: 30, color: colors.onSummary),
          ),
          Text(
            pounds(context.shop.totalDue),
            style: AppText.bold(32, line: 48, color: colors.summaryValue),
          ),
          Text(switch (count) {
            1 => 'فاتورة شراء واحدة',
            2 => 'فاتورتا شراء',
            _ => '${counted(count, 'فاتورة', 'فواتير')} شراء',
          }, style: AppText.regular(12, line: 22, color: colors.textSecondary)),
        ],
      ),
    );
  }
}

class _DueCard extends StatelessWidget {
  const _DueCard(this.due);

  final Purchase due;

  void _open(BuildContext context, String path) {
    shop.open(due);
    context.go(path);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final small = AppText.regular(12, line: 23, color: colors.textPrimary);
    return TapSurface(
      color: colors.card,
      radius: 16,
      onTap: () => _open(context, '/purchases/invoice'),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 5, 14, 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              due.title,
              style: AppText.medium(16, line: 28, color: colors.textPrimary),
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'فاتورة #${due.number}',
                        style: AppText.regular(
                          12,
                          line: 20,
                          color: colors.textMuted,
                        ),
                      ),
                      const Gap(6),
                      Text(
                        'إجمالي الفاتورة: ${money(due.total)}',
                        style: small,
                      ),
                      Text('المدفوع: ${money(due.paid)}', style: small),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      'المتبقي',
                      style: AppText.regular(
                        11,
                        line: 18,
                        color: colors.textMuted,
                      ),
                    ),
                    Text(
                      money(due.due),
                      style: AppText.bold(
                        23,
                        line: 34,
                        color: colors.critical.text,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const Gap(6),
            TapSurface(
              color: colors.brandSoft,
              radius: 14,
              onTap: () => _open(context, '/purchases/pay-due'),
              child: Text(
                'تسديد المستحق',
                textAlign: TextAlign.center,
                style: AppText.medium(15, line: 34, color: colors.onSelected),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
