import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';
import '../return_correction.dart';

/// تعديل المرتجع (06.26).
class EditReturnScreen extends StatefulWidget {
  const EditReturnScreen({super.key});

  @override
  State<EditReturnScreen> createState() => _EditReturnScreenState();
}

class _EditReturnScreenState extends State<EditReturnScreen> with Inputs {
  final GoodsReturn _item = shop.goodsReturn;
  late final List<Line> _lines = [..._item.lines];
  int _index = 0;

  @override
  void initState() {
    super.initState();
    input('quantity', _lines.first.quantity);
  }

  void _choose(int index) {
    _index = index;
    input('quantity').text = money(_lines[index].quantity);
  }

  /// A return can only get smaller: more of it is a new return.
  bool get _valid => _lines.indexed.every(
    (line) => line.$2.quantity <= _item.lines[line.$1].quantity,
  );

  @override
  Widget build(BuildContext context) => AppPage(
    title: 'تعديل المرتجع',
    action: AppButton(
      'مراجعة التصحيح',
      enabled: _valid && _lines.total != _item.total && _lines.total > 0,
      onTap: () => context.go(
        '/returns/correction-review',
        arguments: ReturnCorrection(_item, [
          for (final line in _lines)
            if (line.quantity > 0) line,
        ]),
      ),
    ),
    children: [
      RowList(
        [
          RowData('المرتجع', value: '#${_item.number}'),
          RowData(
            'الفاتورة الأصلية',
            value: _item.source == null ? 'دون فاتورة' : '#${_item.source}',
          ),
        ],
        height: 54,
        gap: 10,
      ),
      const Gap(10),
      for (final (i, line) in _lines.indexed) ...[
        ListRow(
          RowData(
            line.name,
            subtitle: '${money(line.quantity)} × ${money(line.price)}',
            value: pounds(line.total),
          ),
          height: 72,
          selected: _lines.length > 1 && i == _index,
          onTap: _lines.length > 1 ? () => _choose(i) : null,
        ),
        const Gap(10),
      ],
      AppField(
        label: 'الكمية المصححة',
        controller: input('quantity'),
        onChanged: (_) => setState(
          () => _lines[_index] = _lines[_index].copyWith(
            quantity: number('quantity'),
          ),
        ),
        number: true,
      ),
      const Gap(12),
      AppField(
        label: 'ملاحظات التصحيح',
        hint: 'أدخل القيمة',
        height: 82,
        controller: input('notes'),
      ),
      const Gap(12),
      ListRow(
        RowData('قيمة الرد المصححة', value: pounds(_lines.total)),
        height: 54,
      ),
    ],
  );
}
