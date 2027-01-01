import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';
import '../purchase_correction.dart';

/// تصحيح فاتورة شراء (05.06).
class EditPurchaseScreen extends StatefulWidget {
  const EditPurchaseScreen({super.key});

  @override
  State<EditPurchaseScreen> createState() => _EditPurchaseScreenState();
}

class _EditPurchaseScreenState extends State<EditPurchaseScreen> with Inputs {
  final Purchase _purchase = shop.purchase;
  late List<Line> _lines = _purchase.lines;

  Future<void> _edit(Line line) async {
    final changed = await Navigator.of(context)
        .pushNamed<Object?>('/purchases/edit-item', arguments: line);
    if (changed is! Line || !mounted) return;
    setState(
      () => _lines = [
        for (final item in _lines)
          if (item != line) item else if (changed.quantity > 0) changed,
      ],
    );
  }

  bool get _changed =>
      _lines.length != _purchase.lines.length ||
      _lines.total != _purchase.total ||
      _lines.pieces != _purchase.lines.pieces;

  @override
  Widget build(BuildContext context) => AppPage(
    title: 'تصحيح فاتورة شراء',
    action: AppButton(
      'مراجعة التصحيح',
      enabled: _changed && _lines.isNotEmpty,
      onTap: () => context.go(
        '/purchases/correction-review',
        arguments: PurchaseCorrection(_purchase, _lines),
      ),
    ),
    children: [
      ListRow(
        RowData('فاتورة الشراء', value: '#${_purchase.number}'),
        height: 54,
      ),
      const Gap(10),
      for (final line in _lines) ...[
        ListRow(
          RowData(
            line.name,
            subtitle: '${money(line.quantity)} × ${money(line.price)}',
            value: money(line.total),
          ),
          height: 72,
          onTap: () => _edit(line),
        ),
        const Gap(10),
      ],
      if (_lines.isNotEmpty)
        AppButton.card('تعديل بند شراء', onTap: () => _edit(_lines.first)),
      const Gap(12),
      AppField(
        label: 'ملاحظات التصحيح',
        hint: 'أدخل القيمة',
        height: 82,
        controller: input('notes'),
      ),
      const Gap(12),
      const InfoNote(
        'يجب مراجعة أثر التصحيح على الرصيد والتكلفة والمستحق.',
        minHeight: 66,
      ),
    ],
  );
}
