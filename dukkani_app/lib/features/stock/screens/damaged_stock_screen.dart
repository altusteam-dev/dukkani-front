import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// تسجيل تالف (04.22).
class DamagedStockScreen extends StatefulWidget {
  const DamagedStockScreen({super.key});

  @override
  State<DamagedStockScreen> createState() => _DamagedStockScreenState();
}

class _DamagedStockScreenState extends State<DamagedStockScreen> with Inputs {
  void _approve(Product product) {
    final quantity = number('quantity');
    shop
      ..moveStock(
        product.id,
        -quantity,
        'تسجيل تالف',
        cost: product.cost,
        note: text('reason'),
        damaged: true,
      )
      ..updateProduct(
        shop.product.copyWith(
          batches: [
            for (final batch in product.batches)
              batch.name == text('batch')
                  ? Batch(
                      batch.name,
                      batch.quantity - quantity,
                      expiry: batch.expiry,
                      received: batch.received,
                      source: batch.source,
                    )
                  : batch,
          ],
        ),
      );
    context.go('/products/details');
    showNote(context, 'تم تسجيل التالف');
  }

  @override
  Widget build(BuildContext context) {
    final product = context.shop.product;
    final quantity = input('quantity', product.stock > 0 ? 1 : 0);
    final count = amountIn(quantity.text);
    return AppPage(
      title: 'تسجيل تالف',
      action: AppButton(
        'اعتماد التالف',
        enabled: count > 0 && count <= product.stock,
        onTap: () => _approve(product),
      ),
      children: [
        RowList([
          RowData(product.name, value: amountOf(product.stock, product.unit)),
        ], height: 54),
        const Gap(10),
        AppField(label: 'الكمية التالفة', controller: quantity, number: true),
        if (product.batches.isNotEmpty) ...[
          const Gap(12),
          AppField.picker(
            label: 'الدفعة — عند التتبع',
            options: [for (final batch in product.batches) batch.name],
            controller: input('batch', product.batches.first.name),
          ),
        ],
        const Gap(12),
        AppField(
          label: 'السبب',
          hint: 'مثال: تلف العبوة',
          controller: input('reason'),
          height: 82,
        ),
        const Gap(12),
        RowList([
          RowData('آخر تكلفة شراء', value: pounds(product.cost)),
        ], height: 54),
        const Gap(10),
        SummaryCard(
          SummaryData(
            'الخسارة',
            pounds(count * product.cost),
            'المخزون بعد العملية: '
                '${signed(product.stock - count, plus: false)}',
          ),
          tone: Tone.critical,
        ),
        const Gap(12),
        if (count > product.stock)
          InfoNote(
            'الكمية أكبر من المخزون الحالي.',
            tone: Tone.critical,
            minHeight: 66,
          )
        else
          InfoNote('تخصم الكمية وتسجل خسارة التالف مرة واحدة.', minHeight: 66),
      ],
    );
  }
}
