import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// تعديل سعر المنتج (04.26) ثم مراجعته (04.27).
class EditPriceFlow extends StatefulWidget {
  const EditPriceFlow({super.key, this.step = 0});

  /// Step to open on.
  final int step;

  @override
  State<EditPriceFlow> createState() => _EditPriceFlowState();
}

class _EditPriceFlowState extends State<EditPriceFlow> with Inputs {
  late final Product _product = shop.product;
  late bool _inDollars = _product.priceUsd != null;

  num get _price => _inDollars
      ? (number('usd') * shop.rate.value.value * 100).round() / 100
      : number('price');

  void _approve() {
    shop.updateProduct(
      shop.product.copyWith(
        price: _price,
        priceUsd: () => _inDollars ? number('usd') : null,
      ),
    );
    context.go('/products/details');
    showNote(context, 'تم اعتماد السعر الجديد');
  }

  @override
  Widget build(BuildContext context) {
    final price = input('price', _product.price);
    final usd = input(
      'usd',
      _product.priceUsd ?? _product.price / shop.rate.value.value,
    );
    final profit = _price - _product.cost;
    return StepFlow(
      count: 2,
      initial: widget.step,
      barHeight: 5,
      steps: [
        FlowStep(
          title: 'تعديل سعر المنتج',
          number: 1,
          action: NextStepButton('مراجعة السعر', enabled: _price > 0),
          children: [
            const Gap(8),
            RowList(
              [
                RowData(_product.name, to: '/products/details'),
                RowData('آخر تكلفة شراء', value: pounds(_product.cost)),
                RowData('سعر البيع السابق', value: pounds(_product.price)),
              ],
              height: 54,
              gap: 10,
            ),
            const Gap(10),
            FieldLabel('أساس السعر', line: 28),
            const Gap(6),
            ChoiceView(
              const ['ليرة ثابتة', 'مرتبط بالدولار'],
              gap: 8,
              selected: _inDollars ? 1 : 0,
              onChanged: (index) => setState(() => _inDollars = index == 1),
              builder: (index) => AppField(
                label: index == 0
                    ? 'سعر البيع الجديد'
                    : 'سعر البيع الجديد بالدولار',
                controller: index == 0 ? price : usd,
                number: true,
              ),
            ),
            const Gap(12),
            RowList(
              [
                RowData(
                  'الربح التقديري',
                  value: signed(profit, plus: false, as: pounds),
                  tone: profit < 0 ? Tone.critical : Tone.neutral,
                ),
                RowData(
                  'نسبة الربح إلى التكلفة',
                  value: _product.cost == 0
                      ? '—'
                      : signed(
                          profit / _product.cost * 100,
                          plus: false,
                          as: (n) => '${money(n)}%',
                        ),
                ),
              ],
              height: 54,
              gap: 10,
            ),
            const Gap(10),
            AppField(
              label: 'ملاحظات',
              hint: 'أدخل القيمة',
              height: 82,
              controller: input('note'),
            ),
          ],
        ),
        FlowStep(
          title: 'مراجعة تعديل السعر',
          number: 2,
          action: AppButton('اعتماد السعر', onTap: _approve),
          children: [
            const Gap(8),
            RowList(
              [
                RowData('السعر السابق', value: pounds(_product.price)),
                RowData('السعر الجديد', value: pounds(_price)),
                RowData(
                  'الفرق',
                  value: signed(_price - _product.price, as: pounds),
                ),
              ],
              height: 54,
              gap: 10,
            ),
            const Gap(10),
            InfoNote(
              'تتحدث المسودات وفق السعر الجديد، بينما تبقى الفواتير المعتمدة بقيمها الأصلية.',
              minHeight: 66,
            ),
          ],
        ),
      ],
    );
  }
}
