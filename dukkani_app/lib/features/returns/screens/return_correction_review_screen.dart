import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';
import '../return_correction.dart';

/// مراجعة تصحيح المرتجع (06.21).
class ReturnCorrectionReviewScreen extends StatelessWidget {
  const ReturnCorrectionReviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sample = shop.goodsReturn;
    final fix = switch (ModalRoute.of(context)?.settings.arguments) {
      final ReturnCorrection fix => fix,
      _ => ReturnCorrection(sample, sample.lines),
    };
    final item = fix.item;
    return AppPage(
      title: 'مراجعة تصحيح المرتجع',
      action: AppButton(
        'اعتماد التصحيح',
        onTap: () {
          shop.correctReturn(item, fix.lines);
          showNote(context, 'صُحّح المرتجع #${item.number}');
          context.go('/returns/details');
        },
      ),
      children: [
        RowList(
          [
            RowData('الرد السابق', value: money(item.total)),
            RowData('الرد المصحح', value: money(fix.lines.total)),
            RowData('فرق التسوية', value: money(item.total - fix.lines.total)),
            RowData(
              'فرق الكمية',
              value: '${signed(fix.lines.pieces - item.lines.pieces)} قطعة',
            ),
          ],
          height: 54,
          gap: 10,
        ),
        const Gap(10),
        const InfoNote(
          'يعكس الأثر المتغير ويطبق البديل مرة واحدة وفق الفاتورة والتسوية الأصلية.',
          minHeight: 66,
        ),
      ],
    );
  }
}
