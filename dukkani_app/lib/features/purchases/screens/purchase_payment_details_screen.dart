import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// تفاصيل تسديد شراء (05.18).
class PurchasePaymentDetailsScreen extends StatelessWidget {
  const PurchasePaymentDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final purchase = context.shop.purchase;
    final payment =
        shop.opened<PurchasePayment>() ?? purchase.payments.lastOrNull;
    if (payment == null) {
      return const AppPage(
        title: 'تفاصيل تسديد شراء',
        children: [BodyText('لا توجد تسديدات بعد', center: true, line: 48)],
      );
    }
    num before = purchase.total - purchase.returned;
    for (final item in purchase.payments) {
      if (item == payment) break;
      before -= item.amount;
    }
    return AppPage(
      title: 'تفاصيل تسديد شراء',
      children: [
        SummaryCard(
          SummaryData(
            'المبلغ المدفوع',
            pounds(payment.amount),
            '${payment.time.named} · ${payment.time.clock12}',
          ),
        ),
        const Gap(12),
        RowList(
          [
            RowData('فاتورة الشراء', value: '#${purchase.number}'),
            RowData('الوسيلة', value: payment.method.split(' — ').first),
            RowData(
              'العملة',
              value: payment.method.contains('دولار') ? 'دولار' : 'ليرة',
            ),
            RowData('المستحق السابق', value: money(before)),
            RowData('المستحق بعد الدفع', value: money(before - payment.amount)),
          ],
          height: 54,
          gap: 10,
        ),
        const Gap(10),
        const InfoNote('التسديد لا يضيف كمية للمخزون.', minHeight: 60),
      ],
    );
  }
}
