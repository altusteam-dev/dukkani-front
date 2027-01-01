import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';
import '../sale_correction.dart';

/// مراجعة تصحيح البيع (03.08).
class SaleCorrectionReviewScreen extends StatelessWidget {
  const SaleCorrectionReviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sample = shop.sale;
    final fix = switch (ModalRoute.of(context)?.settings.arguments) {
      final SaleCorrection fix => fix,
      _ => SaleCorrection(sample, sample.lines, sample.discount),
    };
    final sale = fix.sale;
    final paid = sale.debt > 0 && sale.paid < fix.total ? sale.paid : fix.total;
    return AppPage(
      title: 'مراجعة تصحيح البيع',
      action: AppButton(
        'اعتماد التصحيح',
        onTap: () {
          shop.correctSale(sale, fix.lines, discount: fix.discount);
          showNote(context, 'صُحّحت الفاتورة #${sale.number}');
          context.go('/sales/invoice');
        },
      ),
      children: [
        RowList(
          [
            RowData('الإجمالي السابق', value: pounds(sale.total)),
            RowData('الإجمالي المصحح', value: pounds(fix.total)),
            RowData('فرق المقبوض', value: signed(paid - sale.paid, as: pounds)),
            RowData(
              'فرق المخزون',
              value: '${signed(sale.lines.pieces - fix.lines.pieces)} قطعة',
            ),
          ],
          height: 54,
          gap: 10,
        ),
        const Gap(10),
        const InfoNote(
          'يطبق فرق الأثر المالي والمخزني مرة واحدة مع حفظ الأصل.',
          minHeight: 66,
        ),
      ],
    );
  }
}
