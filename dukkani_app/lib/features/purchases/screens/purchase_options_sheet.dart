import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';
import '../purchase_correction.dart';

/// خيارات الفاتورة (05.20).
class PurchaseOptionsSheet extends StatelessWidget {
  const PurchaseOptionsSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final purchase = context.shop.purchase;
    return AppSheet(
      title: 'خيارات العملية',
      titleSize: 23,
      gap: 10,
      children: [
        AppButton.card(
          'تسديد المستحق',
          height: 49,
          enabled: !purchase.cancelled && purchase.due > 0,
          to: '/purchases/pay-due',
        ),
        const Gap(8),
        AppButton.card(
          'عرض سجل التسديدات',
          height: 49,
          to: '/purchases/payments',
        ),
        const Gap(8),
        AppButton.card(
          'مرتجع شراء',
          height: 49,
          enabled: !purchase.cancelled,
          onTap: () =>
              context.go('/returns/purchase/items', arguments: purchase),
        ),
        const Gap(8),
        AppButton.card(
          'تصحيح الفاتورة',
          height: 49,
          onTap: () {
            if (canChange(context, purchase)) context.go('/purchases/edit');
          },
        ),
        const Gap(8),
        AppButton.cardDanger(
          'إلغاء الفاتورة',
          height: 49,
          to: '/purchases/cancel',
        ),
      ],
    );
  }
}
