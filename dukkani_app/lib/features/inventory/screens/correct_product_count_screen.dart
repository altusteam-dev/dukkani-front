import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// تصحيح جرد المنتجات (09.44). Opens with the [CountLine] to correct.
class CorrectProductCountScreen extends StatefulWidget {
  const CorrectProductCountScreen({super.key});

  @override
  State<CorrectProductCountScreen> createState() =>
      _CorrectProductCountScreenState();
}

class _CorrectProductCountScreenState extends State<CorrectProductCountScreen>
    with Inputs {
  final ProductCount _count = shop.productCount;
  late final CountLine _line = switch (ModalRoute.of(context)
      ?.settings
      .arguments) {
    final CountLine line => line,
    _ => _count.done.firstWhere(
      (line) => line.difference != 0,
      orElse: () => _count.lines.first,
    ),
  };

  @override
  Widget build(BuildContext context) {
    final before = _line.counted ?? _line.recorded;
    final field = input('quantity', before);
    final change = amountIn(field.text) - before;
    return AppPage(
      title: 'تصحيح جرد المنتجات',
      action: AppButton(
        'اعتماد التصحيح',
        enabled: has('quantity') && change != 0,
        onTap: () {
          shop.correctProductCount(_count, _line, amountIn(field.text));
          showNote(context, 'صُحّح الجرد ${_count.id}');
          context.go('/inventory/products-log');
        },
      ),
      children: [
        ListRow(RowData('جلسة الجرد', value: _count.id), height: 54),
        const Gap(10),
        ListRow(
          RowData(
            _line.name,
            subtitle: 'الكمية المعدودة سابقاً',
            value: money(before),
          ),
          height: 72,
        ),
        const Gap(10),
        AppField(label: 'الكمية الصحيحة', controller: field, number: true),
        const Gap(12),
        ListRow(RowData('فرق التصحيح', value: signed(change)), height: 54),
        const Gap(10),
        AppField(
          label: 'سبب التصحيح',
          hint: 'أدخل القيمة',
          height: 82,
          controller: input('reason'),
        ),
        const Gap(12),
        const InfoNote(
          'تراعى الحركات اللاحقة للعد، ويسجل الفرق فقط دون تكرار التسوية.',
          minHeight: 66,
        ),
      ],
    );
  }
}
