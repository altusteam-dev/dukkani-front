import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../data/category_store.dart';
import '../widgets/barcode_field.dart';
import '../widgets/product_photo_field.dart';
import '../widgets/product_form.dart';

/// المنتجات (04.02).
class AddProductScreen extends StatefulWidget {
  const AddProductScreen({super.key, this.hasPhoto = false});

  /// Shows the picture picked in the photo sheet (04.03).
  final bool hasPhoto;

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen>
    with Inputs, ProductForm {
  @override
  void initState() {
    super.initState();
    photo.value = widget.hasPhoto;
  }

  @override
  Widget build(BuildContext context) => AppPage(
    title: 'إضافة منتج',
    action: AppButton('حفظ المنتج', enabled: complete, onTap: saveNew),
    children: [
      ProductPhotoField(photo),
      const Gap(16),
      AppField(
        label: 'اسم المنتج *',
        hint: 'أدخل القيمة',
        controller: input('name'),
      ),
      const Gap(12),
      BarcodeField(
        label: 'الباركود — اختياري',
        buttonLabel: 'مسح أو توليد باركود داخلي',
        controller: input('barcode'),
      ),
      barcodeWarning,
      const Gap(12),
      AppField.picker(
        label: 'التصنيف',
        options: categoryStore.names,
        hint: 'اختر التصنيف',
        controller: input('category'),
      ),
      const Gap(12),
      AppField.picker(
        label: 'وحدة القياس *',
        to: '/products/unit',
        picks: true,
        controller: input('unit', 'قطعة'),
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
          label: index == 0 ? 'سعر البيع *' : 'سعر البيع بالدولار *',
          hint: 'أدخل القيمة',
          number: true,
          controller: input(index == 0 ? 'price' : 'priceUsd'),
        ),
      ),
      const Gap(12),
      AppField(
        label: 'تكلفة الشراء *',
        hint: 'أدخل القيمة',
        number: true,
        controller: input('cost'),
      ),
      const Gap(12),
      AppField(
        label: 'الكمية الأولية',
        number: true,
        controller: input('quantity', 0),
      ),
      const Gap(12),
      AppField(
        label: 'الحد الأدنى',
        hint: 'أدخل القيمة',
        number: true,
        controller: input('minimum'),
      ),
      const Gap(12),
      AppButton.card('إضافة صورة أو وحدات تعبئة', onTap: openPacks),
    ],
  );
}
