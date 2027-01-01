import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// تزويد المخزون (04.17).
class SupplyStockScreen extends StatefulWidget {
  const SupplyStockScreen({super.key});

  @override
  State<SupplyStockScreen> createState() => _SupplyStockScreenState();
}

class _SupplyStockScreenState extends State<SupplyStockScreen> with Inputs {
  late final Product _product = shop.product;
  bool _newPrice = false;

  Pack? get _pack =>
      _product.packs.where((p) => p.name == text('unit')).firstOrNull;
  num get _pieces => number('quantity') * (_pack?.units ?? 1);

  void _continue() {
    if (_newPrice && number('price') > 0) {
      shop.updateProduct(shop.product.copyWith(price: number('price')));
    }
    shop.purchaseDraft.value = [
      Line(
        _product.id,
        _product.name,
        _pieces,
        number('cost') / (_pack?.units ?? 1),
        unit: _product.unit,
      ),
    ];
    context.go('/purchases/payment');
  }

  @override
  Widget build(BuildContext context) {
    final stock = context.shop.product.stock;
    return AppPage(
      title: 'تزويد المخزون',
      action: AppButton(
        'متابعة الشراء',
        enabled: number('quantity') > 0 && number('cost') > 0,
        onTap: _continue,
      ),
      children: [
        RowList([
          RowData(
            _product.name,
            subtitle: 'المخزون الحالي',
            value: signed(stock, plus: false),
          ),
        ], height: 72),
        const Gap(10),
        AppField(
          label: 'الكمية المضافة',
          hint: 'أدخل القيمة',
          controller: input('quantity', 12),
          number: true,
        ),
        const Gap(12),
        AppField.picker(
          label: 'وحدة الشراء',
          options: [
            _product.unit,
            for (final pack in _product.packs) pack.name,
          ],
          controller: input('unit', _product.unit),
        ),
        const Gap(12),
        AppField(
          label: 'تكلفة الوحدة الجديدة',
          hint: 'أدخل القيمة',
          controller: input('cost', _product.cost),
          number: true,
        ),
        const Gap(12),
        FieldLabel('سياسة سعر البيع', line: 28),
        const Gap(6),
        ChoiceView(
          const ['السعر السابق', 'سعر جديد'],
          gap: 8,
          onChanged: (index) => _newPrice = index == 1,
          builder: (index) => index == 0
              ? null
              : Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: AppField(
                    label: 'سعر البيع الجديد',
                    hint: 'أدخل القيمة',
                    controller: input('price'),
                    number: true,
                  ),
                ),
        ),
        RowList(
          [
            RowData(
              'إجمالي الشراء',
              value: pounds(number('quantity') * number('cost')),
            ),
            RowData(
              'المخزون بعد الشراء',
              value: amountOf(stock + _pieces, _product.unit),
            ),
          ],
          height: 54,
          gap: 10,
        ),
        const Gap(10),
        InfoNote(
          'يسجل التزويد كشراء فعلي، ويستكمل الدفع عبر مسار فاتورة الشراء.',
          minHeight: 66,
        ),
      ],
    );
  }
}
