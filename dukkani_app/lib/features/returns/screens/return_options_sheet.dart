import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';
import '../return_correction.dart';

/// خيارات الفاتورة (06.27).
class ReturnOptionsSheet extends StatelessWidget {
  const ReturnOptionsSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final item = context.shop.goodsReturn;
    final original = openOriginal(context, item);
    return AppSheet(
      minHeight: 326,
      title: 'خيارات العملية',
      titleSize: 23,
      gap: 10,
      children: [
        AppButton.card(
          'تعديل المرتجع',
          height: 49,
          enabled: !item.cancelled,
          to: '/returns/edit',
        ),
        const Gap(8),
        AppButton.card(
          'عرض الفاتورة الأصلية',
          height: 49,
          enabled: original != null,
          onTap: original,
        ),
        const Gap(8),
        AppButton.cardDanger(
          'إلغاء المرتجع',
          height: 49,
          enabled: !item.cancelled,
          to: '/returns/cancel',
        ),
      ],
    );
  }
}
