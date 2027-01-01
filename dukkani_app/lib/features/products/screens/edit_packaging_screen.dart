import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';
import 'packaging_screen.dart';

/// تعديل وحدة التعبئة (90.93).
class EditPackagingScreen extends StatefulWidget {
  const EditPackagingScreen({super.key});

  @override
  State<EditPackagingScreen> createState() => _EditPackagingScreenState();
}

class _EditPackagingScreenState extends State<EditPackagingScreen> with Inputs {
  late final _pack = switch (ModalRoute.of(context)?.settings.arguments) {
    (_, final Pack pack) => pack,
    _ => shop.product.packs.firstOrNull ?? const Pack('باكيت', 6, 200),
  };

  void _save(Pack? changed) {
    final packs = draftPacks(context)?.value ?? shop.product.packs;
    savePacks(context, [
      for (final pack in packs)
        if (pack != _pack) pack else ?changed,
    ]);
    context.go('/products/packaging');
  }

  @override
  Widget build(BuildContext context) => AppPage(
    title: 'تعديل وحدة التعبئة',
    action: AppButton(
      'حفظ التعديل',
      enabled: has('name') && number('units') > 0 && number('price') > 0,
      onTap: () => _save(
        Pack(
          text('name'),
          number('units'),
          number('price'),
          barcode: text('barcode'),
        ),
      ),
    ),
    children: [
      AppField(label: 'اسم الوحدة', controller: input('name', _pack.name)),
      const Gap(12),
      AppField(
        label: 'معامل التحويل',
        controller: input('units', _pack.units),
        number: true,
      ),
      const Gap(12),
      AppField(
        label: 'سعر البيع',
        controller: input('price', _pack.price),
        number: true,
      ),
      const Gap(12),
      AppField(
        label: 'الباركود',
        hint: 'أدخل القيمة',
        controller: input('barcode', _pack.barcode),
      ),
      const Gap(12),
      InfoNote(
        'لا تتغير معاملات التحويل المثبتة في الفواتير السابقة.',
        minHeight: 66,
      ),
      const Gap(12),
      AppButton.danger(
        'إيقاف استخدام الوحدة',
        height: 48,
        onTap: () => _save(null),
      ),
    ],
  );
}
