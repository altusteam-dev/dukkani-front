import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';
import '../widgets/barcode_field.dart';
import 'packaging_screen.dart';

/// إضافة وحدة تعبئة (90.92).
class AddPackagingScreen extends StatefulWidget {
  const AddPackagingScreen({super.key});

  @override
  State<AddPackagingScreen> createState() => _AddPackagingScreenState();
}

class _AddPackagingScreenState extends State<AddPackagingScreen> with Inputs {
  void _save() {
    savePacks(context, [
      ...draftPacks(context)?.value ?? shop.product.packs,
      Pack(
        text('name'),
        number('units'),
        number('price'),
        barcode: text('barcode'),
      ),
    ]);
    context.go('/products/packaging');
  }

  @override
  Widget build(BuildContext context) => AppPage(
    title: 'إضافة وحدة تعبئة',
    action: AppButton(
      'حفظ الوحدة',
      enabled: has('name') && number('units') > 0 && number('price') > 0,
      onTap: _save,
    ),
    children: [
      AppField(
        label: 'اسم الوحدة',
        hint: 'مثال: كرتونة',
        controller: input('name'),
      ),
      const Gap(12),
      AppField(
        label: 'عدد الوحدات الأساسية',
        hint: 'أدخل القيمة',
        controller: input('units'),
        number: true,
      ),
      const Gap(12),
      AppField(
        label: 'سعر بيع الوحدة',
        hint: 'أدخل القيمة',
        controller: input('price'),
        number: true,
      ),
      const Gap(12),
      BarcodeField(
        label: 'باركود الوحدة — اختياري',
        buttonLabel: 'مسح أو توليد باركود',
        controller: input('barcode'),
      ),
      const Gap(12),
      RowList([
        RowData(
          'سعر القطعة بالمعادل',
          value: number('units') == 0
              ? '—'
              : money(number('price') / number('units')),
        ),
      ], height: 54),
      const Gap(10),
      InfoNote(
        'يجب أن يكون معامل التحويل موجباً والباركود فريداً.',
        minHeight: 66,
      ),
    ],
  );
}
