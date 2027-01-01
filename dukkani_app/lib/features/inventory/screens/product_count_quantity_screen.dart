import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// عد كمية المنتج (09.36). Opens with a [CountLine] and closes with what was
/// counted, in single pieces.
class ProductCountQuantityScreen extends StatefulWidget {
  const ProductCountQuantityScreen({super.key});

  @override
  State<ProductCountQuantityScreen> createState() =>
      _ProductCountQuantityScreenState();
}

class _ProductCountQuantityScreenState extends State<ProductCountQuantityScreen>
    with Inputs {
  late final Product _product = switch (ModalRoute.of(context)
      ?.settings
      .arguments) {
    final CountLine line => shop.productById(line.productId) ?? shop.product,
    _ => shop.product,
  };
  late final num? _before = switch (ModalRoute.of(context)
      ?.settings
      .arguments) {
    final CountLine line => line.counted,
    _ => null,
  };

  num get _units =>
      _product.packs
          .where((pack) => pack.name == text('unit'))
          .firstOrNull
          ?.units ??
      1;

  @override
  Widget build(BuildContext context) {
    input('quantity', _before);
    final counted = number('quantity') * _units;
    final difference = has('quantity') ? counted - _product.stock : 0;
    return AppPage(
      title: 'عد كمية المنتج',
      action: AppButton(
        'حفظ العد',
        enabled: has('quantity'),
        onTap: () => Navigator.of(context).pop<Object?>(counted),
      ),
      children: [
        SummaryCard(
          SummaryData(
            _product.name,
            amountOf(_product.stock, _product.unit),
            'الكمية المسجلة عند العد',
          ),
          icon: AppIcons.inventory,
        ),
        const Gap(12),
        AppField.picker(
          label: 'وحدة العد',
          options: [_product.unit, ..._product.packs.map((p) => p.name)],
          controller: input('unit', _product.unit),
        ),
        const Gap(12),
        AppField(
          label: 'الكمية الفعلية',
          hint: '0',
          controller: input('quantity'),
          number: true,
        ),
        const Gap(12),
        ListRow(
          RowData(
            'فرق الكمية',
            value: signed(difference),
            tone: difference < 0
                ? Tone.critical
                : difference > 0
                ? Tone.caution
                : Tone.neutral,
          ),
        ),
        const Gap(8),
        AppField(
          label: 'ملاحظات',
          hint: 'أدخل القيمة',
          height: 86,
          controller: input('notes'),
        ),
        const Gap(12),
        const InfoNote(
          'لا تتغير كمية المخزون قبل اعتماد الجلسة.',
          minHeight: 64,
        ),
      ],
    );
  }
}
