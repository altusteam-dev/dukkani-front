import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';
import '../purchase_correction.dart';

/// مراجعة تصحيح الشراء (05.07).
class PurchaseCorrectionReviewScreen extends StatelessWidget {
  const PurchaseCorrectionReviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sample = shop.purchase;
    final fix = switch (ModalRoute.of(context)?.settings.arguments) {
      final PurchaseCorrection fix => fix,
      _ => PurchaseCorrection(sample, sample.lines),
    };
    final purchase = fix.purchase;
    return AppPage(
      title: 'مراجعة تصحيح الشراء',
      action: AppButton(
        'اعتماد التصحيح',
        onTap: () {
          shop.correctPurchase(purchase, fix.lines);
          showNote(context, 'صُحّحت فاتورة الشراء #${purchase.number}');
          context.go('/purchases/invoice');
        },
      ),
      children: [
        RowList(
          [
            RowData('الإجمالي السابق', value: money(purchase.total)),
            RowData('الإجمالي المصحح', value: money(fix.lines.total)),
            RowData('المبلغ المدفوع', value: money(purchase.paid)),
            RowData(
              'المستحق الجديد',
              value: money(purchase.copyWith(lines: fix.lines).due),
            ),
          ],
          height: 54,
          gap: 10,
        ),
        const Gap(10),
        const InfoNote(
          'تعدل الحركات الناتجة عن التصحيح دون تكرار زيادة المخزون.',
          minHeight: 66,
        ),
      ],
    );
  }
}
