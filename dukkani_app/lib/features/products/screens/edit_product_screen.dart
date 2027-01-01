import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../data/category_store.dart';
import '../widgets/barcode_field.dart';
import '../widgets/product_photo_field.dart';
import '../../../data/shop.dart';
import '../widgets/product_form.dart';

/// المنتجات (04.05).
class EditProductScreen extends StatefulWidget {
  const EditProductScreen({super.key});

  @override
  State<EditProductScreen> createState() => _EditProductScreenState();
}

class _EditProductScreenState extends State<EditProductScreen>
    with Inputs, ProductForm {
  @override
  late final Product old = shop.product;

  @override
  late bool tracksBatches = old.tracksBatches;

  @override
  Widget build(BuildContext context) {
    final profit = typedPrice - number('cost');
    return AppPage(
      title: 'تعديل المنتج',
      action: AppButton(
        'حفظ التعديلات',
        enabled: complete,
        onTap: () {
          save();
          context.go('/products/details');
          showNote(context, 'تم حفظ التعديلات');
        },
      ),
      children: [
        ProductPhotoField(photo),
        const Gap(16),
        AppField(label: 'اسم المنتج *', controller: input('name', old.name)),
        const Gap(12),
        BarcodeField(
          label: 'الباركود',
          buttonLabel: 'مسح أو توليد باركود داخلي',
          controller: input('barcode', old.barcode),
        ),
        barcodeWarning,
        const Gap(12),
        AppField.picker(
          label: 'التصنيف',
          options: categoryStore.names,
          hint: 'اختر التصنيف',
          controller: input('category', categoryStore.nameOf(old.categoryId)),
        ),
        const Gap(12),
        AppField.picker(
          label: 'وحدة القياس',
          controller: input('unit', old.unit),
          to: '/products/unit',
          picks: true,
        ),
        const Gap(12),
        FieldLabel('أساس التسعير', line: 28),
        const Gap(6),
        ChoiceView(
          const ['ثابت بالليرة', 'مرتبط بالدولار'],
          gap: 8,
          selected: inDollars ? 1 : 0,
          onChanged: (index) => setState(() => inDollars = index == 1),
          builder: (index) => AppField(
            label: index == 0 ? 'سعر البيع' : 'سعر البيع بالدولار',
            controller: index == 0
                ? input('price', old.price)
                : input(
                    'priceUsd',
                    old.priceUsd ?? old.price / shop.rate.value.value,
                  ),
            number: true,
          ),
        ),
        const Gap(12),
        AppField(
          label: 'تكلفة الشراء',
          controller: input('cost', old.cost),
          number: true,
        ),
        const Gap(12),
        RowList(
          [
            RowData('الربح التقديري', value: pounds(profit)),
            RowData(
              'نسبة الربح إلى التكلفة',
              value: number('cost') == 0
                  ? '—'
                  : '${money(profit / number('cost') * 100)}%',
            ),
          ],
          height: 54,
          gap: 10,
        ),
        const Gap(10),
        AppField(
          label: 'الحد الأدنى',
          controller: input('minimum', old.minimum),
          number: true,
        ),
        const Gap(12),
        FieldLabel('تتبع الدفعات', line: 28),
        const Gap(6),
        ChoiceGroup(
          const [Choice('مفعّل'), Choice('غير مفعّل')],
          selected: tracksBatches ? 0 : 1,
          gap: 8,
          onChanged: (index) => setState(() => tracksBatches = index == 0),
        ),
        const Gap(12),
        AppButton.card('إدارة وحدات التعبئة', onTap: openPacks),
        const Gap(12),
        AppButton.card(
          'إضافة صورة',
          onTap: () => ProductPhotoField.choose(context, photo),
        ),
        const Gap(12),
        InfoNote(
          'تعديلات الكمية تتم من حركات المخزون، وليس من بيانات المنتج.',
          minHeight: 66,
        ),
      ],
    );
  }
}
