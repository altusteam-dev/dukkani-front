import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';
import '../../reports/widgets/shop_period_field.dart';

/// سجل تحويل العملات (09.12).
class ConversionsScreen extends StatelessWidget {
  const ConversionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final shop = context.shop;
    final conversions = shop.conversions.value
        .where((item) => shop.period.contains(item.time))
        .toList();
    return AppPage(
      title: 'سجل تحويل العملات',
      children: [
        const ShopPeriodField(),
        const Gap(12),
        if (conversions.isEmpty)
          const BodyText(
            'لا توجد تحويلات في هذه الفترة',
            center: true,
            line: 48,
          ),
        RowList([
          for (final item in conversions)
            RowData(
              item.toPounds ? 'دولار إلى ليرة' : 'ليرة إلى دولار',
              subtitle:
                  '${item.toPounds ? dollars(item.usd) : pounds(item.syp)}'
                  ' · ${rateText(item.rate)}',
              value: item.toPounds ? pounds(item.syp) : dollars(item.usd),
            ),
        ], height: 66),
        const Gap(8),
        const InfoNote(
          'التحويلات الداخلية لا تعد دخلاً أو مصروفاً.',
          minHeight: 64,
        ),
      ],
    );
  }
}
