import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../data/category_store.dart';
import '../demo/add_scanned_product_demo.dart';
import '../widgets/product_photo_field.dart';
import '../widgets/product_form.dart';

/// إضافة منتج من باركود غير مسجّل (04.04).
class AddScannedProductScreen extends StatefulWidget {
  const AddScannedProductScreen({super.key});

  @override
  State<AddScannedProductScreen> createState() =>
      _AddScannedProductScreenState();
}

class _AddScannedProductScreenState extends State<AddScannedProductScreen>
    with Inputs, ProductForm {
  /// The barcode that was scanned, when one was.
  String get _scanned => switch (ModalRoute.of(context)?.settings.arguments) {
    final String barcode => barcode,
    _ => AddScannedProductDemo.barcode,
  };

  @override
  Widget build(BuildContext context) => AppPage(
    title: 'إضافة منتج',
    action: AppButton('حفظ المنتج', enabled: complete, onTap: saveNew),
    children: [
      ProductPhotoField(photo),
      const Gap(16),
      const _UnknownBarcodeNote(),
      const Gap(16),
      AppField(
        label: 'اسم المنتج *',
        hint: 'أدخل اسم المنتج',
        height: 48,
        dense: true,
        controller: input('name'),
      ),
      const Gap(12),
      AppField(
        label: 'الباركود',
        outline: BorderSide(color: context.colors.brand, width: 1.2),
        controller: input('barcode', _scanned),
        height: 48,
        dense: true,
        ltr: true,
      ),
      barcodeWarning,
      const Gap(12),
      AppField.picker(
        label: 'التصنيف',
        options: categoryStore.names,
        hint: 'اختر التصنيف',
        height: 48,
        dense: true,
        controller: input('category'),
      ),
      const Gap(12),
      AppField.picker(
        label: 'وحدة القياس *',
        controller: input('unit', 'قطعة'),
        height: 48,
        dense: true,
        to: '/products/unit',
        picks: true,
      ),
      const Gap(12),
      Halves(
        AppField(
          label: 'سعر البيع *',
          hint: inDollars ? r'$0.00' : '0.00 ل.س',
          number: true,
          height: 48,
          dense: true,
          controller: input(inDollars ? 'priceUsd' : 'price'),
          key: ValueKey(inDollars),
        ),
        AppField(
          label: 'تكلفة الشراء *',
          hint: '0.00 ل.س',
          number: true,
          height: 48,
          dense: true,
          controller: input('cost'),
        ),
        gap: 12,
      ),
      const Gap(12),
      AppField.picker(
        label: 'عملة السعر',
        options: FieldOptions.priceCurrencies,
        controller: input('currency', FieldOptions.priceCurrencies.first),
        onPicked: (value) => setState(
          () => inDollars = value == FieldOptions.priceCurrencies.last,
        ),
        height: 48,
        dense: true,
      ),
      const Gap(12),
      Halves(
        AppField(
          label: 'الكمية الأولية',
          controller: input('quantity', 0),
          number: true,
          height: 48,
          dense: true,
        ),
        AppField(
          label: 'الحد الأدنى',
          hint: 'اختياري',
          number: true,
          height: 48,
          dense: true,
          controller: input('minimum'),
        ),
        gap: 12,
      ),
      const Gap(16),
      _OptionalPhotoRow(onTap: () => ProductPhotoField.choose(context, photo)),
      const Gap(16),
      AppButton.card(
        'إضافة وحدات تعبئة',
        icon: AppIcons.plus,
        onTap: openPacks,
      ),
      const Gap(16),
      AppField.picker(
        label: 'تاريخ الصلاحية — حسب إعداد الدفعات',
        hint: 'اختر التاريخ',
        isDate: true,
        height: 48,
        dense: true,
        controller: input('expiry'),
      ),
    ],
  );
}

class _UnknownBarcodeNote extends StatelessWidget {
  const _UnknownBarcodeNote();

  @override
  Widget build(BuildContext context) {
    final tone = context.colors.caution;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
      decoration: BoxDecoration(
        color: tone.background,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        spacing: 14,
        children: [
          AppIcon(AppIcons.warning, size: 22, color: tone.text),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'الباركود غير مسجّل',
                  style: AppText.bold(15, line: 27, color: tone.text),
                ),
                Text(
                  'يمكنك إضافة المنتج باستخدام هذا الباركود.',
                  style: AppText.regular(11, line: 23, color: tone.text),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _OptionalPhotoRow extends StatelessWidget {
  const _OptionalPhotoRow({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return TapSurface(
      color: colors.card,
      radius: 14,
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
        child: Row(
          spacing: 12,
          children: [
            AppIcon(AppIcons.image, size: 24, color: colors.icon),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'إضافة صورة للمنتج',
                    style: AppText.bold(
                      14,
                      line: 30,
                      color: colors.textPrimary,
                    ),
                  ),
                  Text(
                    'اختياري',
                    style: AppText.regular(
                      12,
                      line: 24,
                      color: colors.textMuted,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
