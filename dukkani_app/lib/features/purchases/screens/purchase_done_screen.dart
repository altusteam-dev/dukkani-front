import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// تم اعتماد الشراء (05.11).
class PurchaseDoneScreen extends StatelessWidget {
  const PurchaseDoneScreen({super.key});

  @override
  Widget build(BuildContext context) => _page(context, context.shop.purchase);

  Widget _page(BuildContext context, Purchase purchase) => AppPage(
    title: 'تم اعتماد الشراء',
    gap: 40,
    action: AppButton('عرض الفاتورة', to: '/purchases/invoice'),
    children: [
      ResultIcon(AppIcons.check),
      const Gap(16),
      Text(
        'تم تسجيل الشراء',
        textAlign: TextAlign.center,
        style: AppText.black(23, line: 46, color: context.colors.textPrimary),
      ),
      SizedBox(
        height: 30,
        child: Center(
          child: BodyText('#${purchase.number}', size: 13, center: true),
        ),
      ),
      const Gap(14),
      SummaryCard(
        SummaryData(
          'إجمالي الشراء',
          pounds(purchase.total),
          amountOf(purchase.lines.pieces),
        ),
      ),
      const Gap(12),
      RowList(
        [
          RowData('المدفوع', value: money(purchase.paid)),
          RowData('المستحق', value: money(purchase.due)),
        ],
        height: 54,
        gap: 10,
      ),
      const Gap(10),
      AppButton.card('شراء جديد', to: '/purchases/new'),
    ],
  );
}
