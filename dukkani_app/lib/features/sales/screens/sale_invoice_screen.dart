import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';
import '../sales_section.dart';

/// تفاصيل فاتورة بيع (03.12).
class SaleInvoiceScreen extends StatelessWidget {
  const SaleInvoiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sale = context.shop.sale;
    final returned = shop
        .returnsOfSale(sale)
        .fold<num>(0, (sum, item) => sum + item.total);
    return AppPage(
      title: 'فاتورة بيع',
      titleSize: 26,
      trailing: const AppIconButton(
        AppIcons.more,
        label: 'خيارات',
        to: '/sales/options',
      ),
      action: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppButton.neutral(
            'مرتجع جديد',
            height: 46,
            enabled: !sale.cancelled,
            onTap: () => context.go('/returns/sale/items', arguments: sale),
          ),
          const Gap(15),
          const AppButton('مشاركة PDF', to: '/sales/invoice-pdf'),
        ],
      ),
      children: [
        SummaryCard(
          SummaryData(
            '#${sale.number} · ${sale.time.numeric}',
            pounds(sale.total),
            sale.title,
          ),
          badge: saleState(sale).$1,
          large: true,
        ),
        const Gap(14),
        const SectionTitle('المنتجات'),
        const Gap(8),
        RowList(
          [
            for (final line in sale.lines)
              RowData(
                line.name,
                subtitle:
                    '${amountOf(line.quantity, line.unit)} × '
                    '${money(line.price)}',
                value: pounds(line.total),
              ),
          ],
          height: 72,
          gap: 6,
          strong: true,
        ),
        const Gap(14),
        const SectionTitle('الملخص المالي'),
        const Gap(6),
        DetailsCard([
          RowData('المجموع قبل الخصم', value: pounds(sale.subtotal)),
          RowData('الخصم', value: pounds(sale.discount)),
          RowData('المقبوض الأصلي', value: pounds(sale.paid)),
          if (sale.tip > 0) RowData('الإكرامية', value: pounds(sale.tip)),
          RowData('الدين', value: pounds(sale.debt)),
          if (returned > 0) RowData('مرتجع مرتبط', value: pounds(returned)),
        ]),
      ],
    );
  }
}
