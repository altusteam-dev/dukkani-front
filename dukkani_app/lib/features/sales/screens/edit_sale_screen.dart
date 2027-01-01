import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';
import '../../products/widgets/scan_product.dart';
import '../../sale/models/sale_models.dart';
import '../sale_correction.dart';

/// تعديل فاتورة البيع (03.13).
class EditSaleScreen extends StatefulWidget {
  const EditSaleScreen({super.key});

  @override
  State<EditSaleScreen> createState() => _EditSaleScreenState();
}

class _EditSaleScreenState extends State<EditSaleScreen> with Inputs {
  final Sale _sale = shop.sale;
  late List<Line> _lines = _sale.lines;

  void _setLines(List<Line> lines) {
    setState(() => _lines = lines);
    input('total').text = money(
      lines.isEmpty ? 0 : lines.total - _sale.discount,
    );
  }

  void _edit(Line line) => context.go(
    '/sale/edit-item',
    arguments: LineEdit(
      line,
      (changed) => _setLines([
        for (final item in _lines)
          if (item != line) item else ?changed,
      ]),
    ),
  );

  Future<void> _add() async {
    final product = await scanProduct(context);
    if (product == null || !mounted) return;
    final same = _lines.where((l) => l.productId == product.id).firstOrNull;
    _setLines([
      for (final item in _lines)
        item == same ? item.copyWith(quantity: item.quantity + 1) : item,
      if (same == null) Line(product.id, product.name, 1, product.price),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final total = amountIn(input('total', _sale.total).text);
    final changed =
        total != _sale.total ||
        _lines.length != _sale.lines.length ||
        _lines.indexed.any((l) => l.$2 != _sale.lines[l.$1]);
    return AppPage(
      title: 'تعديل فاتورة البيع',
      action: AppButton(
        'مراجعة التصحيح',
        enabled: changed && _lines.isNotEmpty && total <= _lines.total,
        onTap: () => context.go(
          '/sales/correction-review',
          arguments: SaleCorrection(_sale, _lines, _lines.total - total),
        ),
      ),
      children: [
        ListRow(
          RowData('الفاتورة الأصلية', value: '#${_sale.number}'),
          height: 54,
        ),
        const Gap(10),
        for (final line in _lines) ...[
          ListRow(
            RowData(
              line.name,
              subtitle: '${money(line.quantity)} × ${money(line.price)}',
              value: pounds(line.total),
            ),
            height: 72,
            onTap: () => _edit(line),
          ),
          const Gap(10),
        ],
        if (_lines.isNotEmpty) ...[
          AppButton.card(
            'تعديل الكمية أو السعر',
            onTap: () => _edit(_lines.first),
          ),
          const Gap(12),
        ],
        AppButton.card('إضافة بند', onTap: _add),
        const Gap(12),
        AppField(
          label: 'المبلغ المصحح',
          controller: input('total'),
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
        const InfoNote(
          'تعالج المرتجعات والتسديدات المرتبطة قبل اعتماد أي تعديل مؤثر.',
          minHeight: 66,
        ),
      ],
    );
  }
}
