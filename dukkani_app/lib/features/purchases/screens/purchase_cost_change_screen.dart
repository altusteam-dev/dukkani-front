import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// A product whose cost a purchase changed to [cost].
class CostChange {
  const CostChange(this.product, this.cost);

  /// As it was before the purchase.
  final Product product;
  final num cost;
}

/// تغير تكلفة الشراء (05.10). Goes through the changed products one by one.
class PurchaseCostChangeScreen extends StatefulWidget {
  const PurchaseCostChangeScreen({super.key});

  @override
  State<PurchaseCostChangeScreen> createState() =>
      _PurchaseCostChangeScreenState();
}

class _PurchaseCostChangeScreenState extends State<PurchaseCostChangeScreen>
    with Inputs {
  late final List<CostChange> _changes = switch (ModalRoute.of(context)
      ?.settings
      .arguments) {
    final List<CostChange> changes when changes.isNotEmpty => changes,
    _ => [CostChange(shop.product, shop.product.cost + 2)],
  };
  int _index = 0;
  bool _newPrice = false;

  void _save() {
    final product = shop.productById(_changes[_index].product.id);
    if (_newPrice && product != null) {
      shop.updateProduct(product.copyWith(price: number('price')));
    }
    if (_index == _changes.length - 1) {
      return context.finish('/purchases/done', leaving: '/purchases');
    }
    setState(() {
      _index++;
      _newPrice = false;
    });
    input('price').text = money(_changes[_index].product.price);
  }

  @override
  Widget build(BuildContext context) {
    final CostChange(:product, :cost) = _changes[_index];
    input('price', product.price);
    final price = _newPrice ? number('price') : product.price;
    final margin = cost == 0 ? 0 : ((price - cost) * 100 / cost).round();
    return AppPage(
      title: 'تغير تكلفة الشراء',
      action: AppButton(
        'اعتماد السعر المختار',
        enabled: price > 0,
        onTap: _save,
      ),
      children: [
        RowList(
          [
            RowData(
              product.name,
              onTap: () {
                shop.open(product);
                context.go('/products/details');
              },
            ),
            RowData('التكلفة السابقة', value: money(product.cost)),
            RowData('التكلفة الجديدة', value: money(cost)),
            RowData('سعر البيع الحالي', value: money(product.price)),
          ],
          height: 54,
          gap: 10,
        ),
        const Gap(10),
        const FieldLabel('سعر البيع', line: 28),
        const Gap(6),
        ChoiceGroup(
          const [Choice('إبقاء السابق'), Choice('سعر جديد')],
          gap: 8,
          selected: _newPrice ? 1 : 0,
          onChanged: (index) => setState(() => _newPrice = index == 1),
        ),
        const Gap(12),
        InPlace(
          value: _newPrice,
          child: _newPrice
              ? Stacked([
                  AppField(
                    label: 'سعر البيع الجديد',
                    controller: input('price'),
                    number: true,
                  ),
                  const Gap(12),
                ])
              : null,
        ),
        ListRow(
          RowData(
            'نسبة الربح الحالية',
            value: '\u2066$margin%\u2069',
            tone: margin < 0 ? Tone.critical : Tone.neutral,
          ),
          height: 54,
        ),
        const Gap(10),
        const InfoNote(
          'يبقى سعر البيع مستقلاً عن تكلفة الشراء.',
          minHeight: 60,
        ),
      ],
    );
  }
}
