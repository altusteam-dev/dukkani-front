import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// أيام العمل (09.40).
class WorkDaysScreen extends StatelessWidget {
  const WorkDaysScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final shop = context.shop;
    void open(DateTime day) {
      shop.open(day);
      context.go('/inventory/work-day');
    }

    return AppPage(
      title: 'أيام العمل',
      children: [
        SummaryCard(
          SummaryData(
            'يوم العمل الحالي',
            'مفتوح',
            '${now().named} · ينتهي 00:00',
          ),
          icon: AppIcons.inventory,
        ),
        const Gap(12),
        ListRow(
          RowData('تفاصيل اليوم الحالي', onTap: () => open(dayOf(now()))),
        ),
        const Gap(8),
        const SectionTitle('الأيام السابقة', line: 34, bold: true),
        const Gap(6),
        RowList([
          for (final day in shop.pastDays)
            RowData(
              day.named,
              subtitle: shop.isOpenDay(day)
                  ? 'أعيد فتحه للتصحيح'
                  : 'تم الإغلاق 00:00',
              value: shop.isOpenDay(day) ? 'مفتوح' : 'مغلق',
              onTap: () => open(day),
            ),
        ], height: 66),
        const Gap(8),
        const InfoNote('إغلاق يوم العمل لا يشترط إجراء الجرد.', minHeight: 64),
      ],
    );
  }
}
