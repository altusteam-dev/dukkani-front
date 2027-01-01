import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// إلغاء فاتورة البيع (03.09).
class CancelSaleSheet extends StatelessWidget {
  const CancelSaleSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final sale = context.shop.sale;
    return AppSheet(
      minHeight: 430,
      title: 'إلغاء فاتورة البيع',
      action: AppButton.danger(
        'تأكيد الإلغاء',
        enabled: !sale.cancelled,
        onTap: () {
          // What was returned from it must be undone first.
          if (shop.returnsOfSale(sale).isNotEmpty) {
            return context.go('/sales/edit-blocked');
          }
          shop.cancelSale(sale);
          showNote(context, 'ألغيت الفاتورة #${sale.number}');
          context.back();
        },
      ),
      children: [
        RowList(
          [
            RowData('رقم الفاتورة', value: '#${sale.number}'),
            RowData('قيمة الفاتورة', value: pounds(sale.total)),
          ],
          height: 54,
          gap: 10,
        ),
        const Gap(10),
        const InfoNote(
          'تعالج العمليات اللاحقة أولاً ثم تعكس الآثار المالية والمخزنية والدين، وتبقى الفاتورة ملغاة في السجل.',
          tone: Tone.caution,
          minHeight: 87,
        ),
      ],
    );
  }
}
