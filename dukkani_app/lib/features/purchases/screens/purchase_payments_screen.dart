import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// سجل تسديدات الشراء (05.09).
class PurchasePaymentsScreen extends StatelessWidget {
  const PurchasePaymentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final purchase = context.shop.purchase;
    return AppPage(
      title: 'سجل تسديدات الشراء',
      action: AppButton(
        'تسجيل تسديد',
        enabled: !purchase.cancelled && purchase.due > 0,
        to: '/purchases/pay-due',
      ),
      children: [
        ListRow(RowData('الفاتورة', value: '#${purchase.number}'), height: 54),
        const Gap(10),
        SummaryCard(
          SummaryData(
            'المستحق الحالي',
            pounds(purchase.due),
            'الإجمالي: ${pounds(purchase.total)}',
          ),
        ),
        const Gap(12),
        if (purchase.payments.isEmpty)
          const BodyText('لا توجد تسديدات بعد', center: true, line: 48),
        for (final (index, payment) in purchase.payments.indexed) ...[
          ListRow(
            RowData(
              index == 0 ? 'الدفعة الأولى' : 'تسديد لاحق',
              subtitle:
                  '${payment.time.named} · '
                  '${payment.method.contains('شام') ? 'شام كاش' : 'نقد'}',
              value: pounds(payment.amount),
            ),
            height: 72,
            onTap: () {
              shop.open(payment);
              context.go('/purchases/payment-details');
            },
          ),
          const Gap(10),
        ],
        ListRow(
          RowData('إجمالي المدفوع', value: pounds(purchase.paid)),
          height: 54,
        ),
      ],
    );
  }
}
