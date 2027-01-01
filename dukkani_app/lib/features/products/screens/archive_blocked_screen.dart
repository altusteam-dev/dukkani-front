import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// تعذر أرشفة المنتج (04.29).
class ArchiveBlockedScreen extends StatelessWidget {
  const ArchiveBlockedScreen({super.key});

  @override
  Widget build(BuildContext context) => AppPage(
    title: 'تعذر أرشفة المنتج',
    action: AppButton('تسوية المخزون', to: '/stock/adjust'),
    children: [
      SummaryCard(
        SummaryData(
          'المخزون الحالي',
          amountOf(context.shop.product.stock, context.shop.product.unit),
          'يجب تسوية الكمية للصفر',
        ),
        tone: Tone.caution,
      ),
      const Gap(12),
      InfoNote('لا يمكن أرشفة أو حذف منتج ذي رصيد غير صفري.', minHeight: 66),
    ],
  );
}
