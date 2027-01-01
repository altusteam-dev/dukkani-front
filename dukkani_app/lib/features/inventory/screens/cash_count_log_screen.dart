import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';
import '../../reports/widgets/shop_period_field.dart';

/// سجل الجرد المالي (09.33).
class CashCountLogScreen extends StatelessWidget {
  const CashCountLogScreen({super.key});

  static (String, Tone) _state(CashCount count) => count.matches
      ? ('مطابق', Tone.positive)
      : count.net == 0
      ? ('غير مطابق', Tone.caution)
      : (
          signed(count.net, as: pounds),
          count.net < 0 ? Tone.critical : Tone.positive,
        );

  @override
  Widget build(BuildContext context) {
    final shop = context.shop;
    final counts = [
      for (final count in shop.cashCounts.value)
        if (shop.period.contains(count.time)) count,
    ];
    return AppPage(
      title: 'سجل الجرد المالي',
      children: [
        const ShopPeriodField(),
        const Gap(12),
        if (counts.isEmpty)
          const BodyText('لا يوجد جرد في هذه الفترة', center: true, line: 48),
        RowList([
          for (final count in counts)
            RowData(
              'جرد ${count.id}',
              subtitle: '${count.time.named} · معتمد',
              value: _state(count).$1,
              tone: _state(count).$2,
              onTap: () {
                shop.open(count);
                context.go('/inventory/cash-details');
              },
            ),
        ], height: 66),
      ],
    );
  }
}
