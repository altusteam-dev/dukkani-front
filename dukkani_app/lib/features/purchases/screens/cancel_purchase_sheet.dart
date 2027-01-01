import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';
import '../purchase_correction.dart';

/// إلغاء فاتورة الشراء (05.08).
class CancelPurchaseSheet extends StatelessWidget {
  const CancelPurchaseSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final purchase = context.shop.purchase;
    return AppSheet(
      minHeight: 470,
      title: 'إلغاء فاتورة الشراء',
      action: AppButton.danger(
        'تأكيد الإلغاء',
        onTap: () {
          if (canChange(context, purchase)) {
            shop.cancelPurchase(purchase);
            showNote(context, 'ألغيت فاتورة الشراء #${purchase.number}');
          }
          context.back();
        },
      ),
      children: [
        RowList(
          [
            RowData('الفاتورة', value: '#${purchase.number}'),
            RowData('المبلغ المدفوع', value: pounds(purchase.paid)),
            RowData('المستحق', value: pounds(purchase.due)),
          ],
          height: 54,
          gap: 10,
        ),
        const Gap(10),
        const InfoNote(
          'تعالج التسديدات والمرتجعات المرتبطة قبل عكس أثر الشراء.',
          tone: Tone.critical,
          minHeight: 66,
        ),
      ],
    );
  }
}
