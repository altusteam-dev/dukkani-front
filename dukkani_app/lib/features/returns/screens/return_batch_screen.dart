import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// تحديد الدفعة المرتجعة (06.19). Opens with a product and its quantity, and
/// closes with the name of the batches that take it.
class ReturnBatchScreen extends StatefulWidget {
  const ReturnBatchScreen({super.key});

  @override
  State<ReturnBatchScreen> createState() => _ReturnBatchScreenState();
}

class _ReturnBatchScreenState extends State<ReturnBatchScreen> with Inputs {
  late final (Product, num) _opened = switch (ModalRoute.of(context)
      ?.settings
      .arguments) {
    (final Product product, final num quantity) => (product, quantity),
    _ => (shop.product, 2),
  };
  List<Batch> get _batches => _opened.$1.batches;
  int _index = 0;

  num _into(int index) => _batches.length == 1
      ? _opened.$2
      : index == _index
      ? number('quantity')
      : index == (_index == 0 ? 1 : 0)
      ? _opened.$2 - number('quantity')
      : 0;

  @override
  Widget build(BuildContext context) {
    final (product, quantity) = _opened;
    input('quantity', quantity);
    final fits = _batches.isEmpty || number('quantity') <= quantity;
    return AppPage(
      title: 'تحديد الدفعة المرتجعة',
      action: AppButton(
        'حفظ الاختيار',
        enabled: fits,
        onTap: () => Navigator.of(context).pop<Object?>(
          _batches.isEmpty
              ? null
              : [
                  for (final (i, batch) in _batches.indexed)
                    if (_into(i) > 0) '${batch.name}: ${money(_into(i))}',
                ].join('، '),
        ),
      ),
      children: [
        ListRow(
          RowData(product.name, value: amountOf(quantity, product.unit)),
          height: 54,
        ),
        const Gap(10),
        if (_batches.isEmpty)
          const InfoNote('لا توجد دفعات مسجلة لهذا المنتج.', minHeight: 66),
        for (final (i, batch) in _batches.indexed) ...[
          ListRow(
            RowData(
              'دفعة ${batch.name}',
              subtitle: batch.expiry == null
                  ? 'دون صلاحية'
                  : 'الصلاحية ${batch.expiry!.named}',
              value: money(_into(i)),
            ),
            height: 72,
            selected: i == _index,
            onTap: () => setState(() => _index = i),
          ),
          const Gap(10),
        ],
        if (_batches.isNotEmpty) ...[
          AppField(
            key: ValueKey(_index),
            label: 'الكمية المعادة إلى ${_batches[_index].name}',
            controller: input('quantity'),
            number: true,
          ),
          const Gap(12),
          const InfoNote(
            'يعاد السليم إلى الدفعة الأصلية إذا كانت معروفة.',
            minHeight: 66,
          ),
        ],
      ],
    );
  }
}
