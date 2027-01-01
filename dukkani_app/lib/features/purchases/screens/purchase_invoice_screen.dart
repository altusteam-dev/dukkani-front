import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';
import '../purchase_correction.dart';
import '../purchases_section.dart';

/// تفاصيل فاتورة شراء (05.17).
class PurchaseInvoiceScreen extends StatelessWidget {
  const PurchaseInvoiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final purchase = context.shop.purchase;
    return AppPage(
      title: 'فاتورة شراء',
      titleSize: 26,
      trailing: const AppIconButton(
        AppIcons.more,
        label: 'خيارات',
        to: '/purchases/options',
      ),
      action: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppButton.neutral(
            'مرتجع شراء',
            height: 46,
            enabled: !purchase.cancelled,
            onTap: () =>
                context.go('/returns/purchase/items', arguments: purchase),
          ),
          const Gap(15),
          AppButton(
            'تسديد المستحق',
            enabled: !purchase.cancelled && purchase.due > 0,
            to: '/purchases/pay-due',
          ),
        ],
      ),
      children: [
        SummaryCard(
          SummaryData(
            '#${purchase.number} · ${purchase.time.numeric}',
            pounds(purchase.total),
            purchase.title,
          ),
          badge: purchaseState(purchase).$1,
          large: true,
        ),
        const Gap(14),
        const SectionTitle('المنتجات'),
        const Gap(8),
        RowList(
          [for (final line in purchase.lines) purchaseRow(line)],
          height: 72,
          gap: 6,
          strong: true,
        ),
        const Gap(14),
        const SectionTitle('الملخص المالي'),
        const Gap(6),
        DetailsCard([
          RowData('المدفوع', value: pounds(purchase.paid)),
          if (purchase.returned > 0)
            RowData('خصم المرتجعات', value: pounds(purchase.returned)),
          RowData(
            'المستحق',
            value: pounds(purchase.due),
            tone: purchase.due > 0 ? Tone.critical : Tone.neutral,
          ),
          if (purchase.payments.isNotEmpty)
            RowData(
              'وسيلة الدفع',
              value: {for (final p in purchase.payments) p.method}.join('، '),
            ),
          for (final payment in purchase.payments.reversed.take(3))
            RowData(
              'سجل التسديد',
              value: '${money(payment.amount)} · ${payment.time.numeric}',
            ),
        ]),
      ],
    );
  }
}
