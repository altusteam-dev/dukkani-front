import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// تفاصيل يوم العمل (09.47). Shows the day that was opened, or yesterday.
class WorkDayScreen extends StatelessWidget {
  const WorkDayScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final shop = context.shop;
    final day = dayOf(
      shop.opened<DateTime>() ?? now().subtract(const Duration(days: 1)),
    );
    final only = Period(day.named, day, day);
    final open = shop.isOpenDay(day);
    final bought = shop.purchases.value
        .where((p) => !p.cancelled && only.contains(p.time))
        .fold<num>(0, (sum, p) => sum + p.total);
    final count = shop.cashCounts.value
        .where((c) => only.contains(c.time))
        .firstOrNull;
    return AppPage(
      title: 'تفاصيل يوم العمل',
      action: AppButton(
        'إعادة فتح للتصحيح',
        enabled: !open,
        to: '/inventory/reopen-day',
      ),
      children: [
        SummaryCard(
          SummaryData(
            day.named,
            open ? 'يوم مفتوح' : 'يوم مغلق',
            '${shop.workHours.$1} — 00:00',
          ),
          icon: AppIcons.inventory,
        ),
        const Gap(12),
        RowList([
          RowData('إجمالي المبيعات', value: pounds(shop.netSales(only))),
          RowData('المشتريات', value: pounds(bought)),
          RowData(
            'الرصيد الافتتاحي',
            value: signed(shop.worthBefore(day), plus: false, as: pounds),
          ),
          RowData(
            daysAgo(day) == 0 ? 'الرصيد الحالي' : 'الرصيد الختامي',
            value: signed(
              shop.worthBefore(DateTime(day.year, day.month, day.day + 1)),
              plus: false,
              as: pounds,
            ),
          ),
          if (count == null)
            const RowData('الجرد المالي المرتبط', value: 'لا يوجد')
          else
            RowData(
              'الجرد المالي المرتبط',
              onTap: () {
                shop.open(count);
                context.go('/inventory/cash-details');
              },
            ),
          RowData(
            'سجل التصحيحات',
            onTap: () {
              shop.reportPeriod.value = only;
              context.go('/cash/movements');
            },
          ),
        ]),
        const Gap(8),
        const InfoNote(
          'إعادة فتح اليوم تعيد احتساب الأرصدة والتقارير والترحيل بعد التصحيح.',
          tone: Tone.caution,
          minHeight: 86,
        ),
      ],
    );
  }
}
