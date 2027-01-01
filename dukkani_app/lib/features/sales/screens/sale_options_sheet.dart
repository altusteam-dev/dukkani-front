import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../sale_correction.dart';

/// خيارات الفاتورة (03.15).
class SaleOptionsSheet extends StatelessWidget {
  const SaleOptionsSheet({super.key});

  @override
  Widget build(BuildContext context) => AppSheet(
    title: 'خيارات العملية',
    titleSize: 23,
    gap: 10,
    children: [
      AppButton.card(
        'تعديل الفاتورة',
        height: 49,
        onTap: () => editSale(context),
      ),
      const Gap(8),
      AppButton.card('مشاركة PDF', height: 49, to: '/sales/invoice-pdf'),
      const Gap(8),
      AppButton.cardDanger('إلغاء الفاتورة', height: 49, to: '/sales/cancel'),
      const Gap(8),
      AppButton.cardDanger(
        'إزالة الفاتورة من السجل',
        height: 49,
        to: '/sales/remove',
      ),
    ],
  );
}
