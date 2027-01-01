import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// إضافة بند (05.14) وتعديل بند (05.19). Opens with a [Line] and closes
/// with the changed one. A quantity of zero removes the line.
class PurchaseLineSheet extends StatefulWidget {
  const PurchaseLineSheet({super.key, required this.title});

  final String title;

  @override
  State<PurchaseLineSheet> createState() => _PurchaseLineSheetState();
}

class _PurchaseLineSheetState extends State<PurchaseLineSheet> with Inputs {
  late final Line _initial = switch (ModalRoute.of(context)
      ?.settings
      .arguments) {
    final Line line => line,
    _ => Line(shop.product.id, shop.product.name, 20, shop.product.cost),
  };
  late Product? _product = shop.productById(_initial.productId);

  Pack? get _pack =>
      _product?.packs.where((pack) => pack.name == text('unit')).firstOrNull;

  /// The line in single pieces and pounds.
  Line get _line {
    final units = _pack?.units ?? 1;
    final rate = text('currency').contains('دولار') ? shop.rate.value.value : 1;
    return Line(
      _product?.id ?? _initial.productId,
      _product?.name ?? _initial.name,
      number('quantity') * units,
      number('cost') * rate / units,
    );
  }

  Future<void> _changeProduct() async {
    final product = await Navigator.of(context)
        .pushNamed<Object?>('/purchases/pick-product');
    if (product is! Product || !mounted) return;
    setState(() => _product = product);
    input('unit').text = product.unit;
    input('currency').text = FieldOptions.currencies.first;
    input('cost').text = money(product.cost);
  }

  void _pickUnit(String unit) {
    input('cost').text = money((_product?.cost ?? 0) * (_pack?.units ?? 1));
    input('currency').text = FieldOptions.currencies.first;
  }

  void _pickCurrency(String currency) {
    final pounds = (_product?.cost ?? 0) * (_pack?.units ?? 1);
    input('cost').text = money(
      currency.contains('دولار') ? pounds / shop.rate.value.value : pounds,
    );
  }

  @override
  Widget build(BuildContext context) {
    final product = _product;
    input('quantity', _initial.quantity);
    input('unit', product?.unit ?? _initial.unit);
    input('cost', _initial.price);
    input('currency', FieldOptions.currencies.first);
    final line = _line;
    return AppSheet(
      minHeight: 524,
      title: widget.title,
      titleSize: 23,
      gap: 10,
      action: line.quantity == 0
          ? AppButton.danger(
              'إزالة البند',
              onTap: () => Navigator.of(context).pop<Object?>(line),
            )
          : AppButton(
              'حفظ البند · ${pounds(line.total)}',
              onTap: () => Navigator.of(context).pop<Object?>(line),
            ),
      children: [
        AppField.picker(
          key: ValueKey(product?.id),
          bordered: true,
          label: 'المنتج',
          value: line.name,
          onTap: _changeProduct,
          height: 48,
          dense: true,
        ),
        const Gap(11),
        Halves(
          AppField(
            bordered: true,
            label: 'الكمية',
            controller: input('quantity'),
            height: 48,
            dense: true,
            number: true,
          ),
          AppField.picker(
            bordered: true,
            label: 'وحدة الشراء',
            options: [
              product?.unit ?? _initial.unit,
              ...?product?.packs.map((pack) => pack.name),
            ],
            controller: input('unit'),
            onPicked: _pickUnit,
            height: 48,
            dense: true,
          ),
          gap: 12,
        ),
        const Gap(11),
        Halves(
          AppField(
            bordered: true,
            label: 'تكلفة الوحدة',
            controller: input('cost'),
            height: 48,
            dense: true,
            number: true,
          ),
          AppField.picker(
            bordered: true,
            label: 'عملة التكلفة',
            options: FieldOptions.currencies,
            controller: input('currency'),
            onPicked: _pickCurrency,
            height: 48,
            dense: true,
          ),
          gap: 12,
        ),
        const Gap(11),
        AppField.picker(
          bordered: true,
          label: 'الدفعة / الصلاحية (عند التتبع)',
          options: [
            for (final batch in product?.batches ?? const <Batch>[]) batch.name,
            'دفعة جديدة',
          ],
          controller: input('batch', 'اختيار الدفعة أو إضافة دفعة'),
          height: 48,
          dense: true,
        ),
        const Gap(38),
      ],
    );
  }
}
