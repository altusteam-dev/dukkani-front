import 'package:flutter/widgets.dart';

import '../../core/widgets/kit.dart';
import '../../data/shop.dart';

/// 90.60 and 90.63 to 90.65 | تم البيع بنجاح
///
/// Back goes home, because the approved invoice can no longer be edited here.
class SaleSuccessScreen extends StatelessWidget {
  const SaleSuccessScreen({super.key});

  static String _note(Sale sale) => switch (sale.status) {
    PayStatus.paid when sale.method == Account.dollars.method =>
      'مدفوع نقداً بالدولار',
    PayStatus.paid => 'مدفوع بالكامل',
    PayStatus.partial => 'مدفوع ${money(sale.paid)} · دين ${pounds(sale.debt)}',
    PayStatus.debt => 'دين كامل · ${pounds(sale.debt)}',
  };

  @override
  Widget build(BuildContext context) {
    final sale = context.shop.sale;
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) context.go('/');
      },
      child: AppPage(
        title: 'تم البيع بنجاح',
        action: AppButton(
          'بيع جديد',
          onTap: () => Navigator.of(
            context,
          ).pushNamedAndRemoveUntil('/sale/manual', (route) => route.isFirst),
        ),
        children: [
          const Gap(24),
          const ResultIcon(AppIcons.check),
          const Gap(16),
          Text(
            'تم اعتماد الفاتورة',
            textAlign: TextAlign.center,
            style: AppText.black(
              23,
              line: 46,
              color: context.colors.textPrimary,
            ),
          ),
          BodyText('#${sale.number}', line: 30, center: true),
          const Gap(14),
          SummaryCard(
            SummaryData('إجمالي الفاتورة', pounds(sale.total), _note(sale)),
          ),
          const Gap(12),
          const AppButton.card('مشاركة الفاتورة PDF', to: '/sales/invoice-pdf'),
          const Gap(12),
          const AppButton.card('عرض تفاصيل الفاتورة', to: '/sales/invoice'),
          const Gap(12),
          const AppButton.card('العودة إلى الرئيسية', to: '/'),
        ],
      ),
    );
  }
}
