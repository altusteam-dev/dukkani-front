import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// إضافة دفعة (90.96).
class AddBatchScreen extends StatefulWidget {
  const AddBatchScreen({super.key});

  @override
  State<AddBatchScreen> createState() => _AddBatchScreenState();
}

class _AddBatchScreenState extends State<AddBatchScreen> with Inputs {
  late final Product _product = shop.product;

  void _continue() {
    shop
      ..updateProduct(
        shop.product.copyWith(
          tracksBatches: true,
          batches: [
            ...shop.product.batches,
            Batch(
              'دفعة ${text('name')}',
              number('quantity'),
              expiry: dateIn(text('expiry')),
              received: now(),
              source: 'شراء #${shop.nextPurchase}',
            ),
          ],
        ),
      )
      ..purchaseDraft.value = [
        Line(
          _product.id,
          _product.name,
          number('quantity'),
          number('cost'),
          unit: _product.unit,
        ),
      ];
    context.go('/purchases/payment');
  }

  @override
  Widget build(BuildContext context) => AppPage(
    title: 'إضافة دفعة',
    action: AppButton(
      'متابعة تسجيل الشراء',
      enabled: has('name') && number('quantity') > 0 && number('cost') > 0,
      onTap: _continue,
    ),
    children: [
      AppField(label: 'مرجع الدفعة', controller: input('name', 'B-016')),
      const Gap(12),
      AppField(
        label: 'الكمية',
        controller: input('quantity', 12),
        number: true,
      ),
      const Gap(12),
      AppField.picker(
        label: 'تاريخ الصلاحية',
        hint: 'اختر التاريخ',
        isDate: true,
        controller: input('expiry'),
      ),
      const Gap(12),
      AppField(
        label: 'تكلفة الوحدة',
        controller: input('cost', _product.cost),
        number: true,
      ),
      const Gap(12),
      InfoNote(
        'تعتمد الكمية والتكلفة من عملية الشراء، دون زيادة الرصيد مرتين.',
        minHeight: 66,
      ),
    ],
  );
}
