import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// إلغاء المرتجع (06.22).
class CancelReturnSheet extends StatelessWidget {
  const CancelReturnSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final item = context.shop.goodsReturn;
    return AppSheet(
      minHeight: 420,
      title: 'إلغاء المرتجع',
      action: AppButton.danger(
        'تأكيد الإلغاء',
        enabled: !item.cancelled,
        onTap: () {
          shop.cancelReturn(item);
          showNote(context, 'ألغي المرتجع #${item.number}');
          context.back();
        },
      ),
      children: [
        RowList(
          [
            RowData('المرتجع', value: '#${item.number}'),
            RowData('قيمة المرتجع', value: pounds(item.total)),
          ],
          height: 54,
          gap: 10,
        ),
        const Gap(10),
        const InfoNote(
          'يعكس الإلغاء أثر الرد والمخزون والتسوية بعد التحقق من العمليات المرتبطة.',
          tone: Tone.critical,
          minHeight: 66,
        ),
      ],
    );
  }
}
