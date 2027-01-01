import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';
import '../../shop/data/shop_store.dart';

/// معاينة الفاتورة PDF (03.11).
class InvoicePdfScreen extends StatelessWidget {
  const InvoicePdfScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sale = context.shop.sale;
    return AppPage(
      title: 'معاينة الفاتورة PDF',
      action: AppButton(
        'مشاركة PDF',
        onTap: () => showLater(context, 'مشاركة PDF'),
      ),
      children: [
        SummaryCard(
          SummaryData(
            shopStore.value.name,
            'فاتورة #${sale.number}',
            sale.time.numeric,
          ),
        ),
        const Gap(12),
        RowList(
          [
            for (final line in sale.lines)
              RowData(
                line.name,
                subtitle: '${money(line.quantity)} × ${money(line.price)}',
                value: money(line.total),
              ),
          ],
          height: 72,
          gap: 10,
        ),
        const Gap(10),
        RowList(
          [
            if (sale.discount > 0)
              RowData('الخصم', value: pounds(sale.discount)),
            RowData('الإجمالي', value: pounds(sale.total)),
            RowData('المدفوع', value: pounds(sale.paid)),
            RowData('الدين', value: pounds(sale.debt)),
          ],
          height: 54,
          gap: 10,
        ),
        const Gap(10),
        const InfoNote('شكراً لزيارتكم', minHeight: 60),
      ],
    );
  }
}
