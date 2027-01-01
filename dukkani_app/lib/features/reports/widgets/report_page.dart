import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';
import '../report.dart';
import 'shop_period_field.dart';

/// The layout that the reports share: the period, the main number, a chart
/// and the details. All of it follows the period.
class ReportPage extends StatelessWidget {
  const ReportPage(this.read, {super.key, this.empty = false});

  final Report Function(Shop shop) read;

  /// Shows the page of a period without sales, whatever the numbers are.
  final bool empty;

  @override
  Widget build(BuildContext context) {
    final report = read(context.shop);
    final summary = report.summary;
    final chart = report.chart;
    final nothing = empty || report.isEmpty;
    return AppPage(
      title: report.title,
      action: nothing
          ? null
          : AppButton(
              'تصدير التقرير',
              onTap: () =>
                  context.go('/reports/export', arguments: report.title),
            ),
      children: [
        const ShopPeriodField(),
        const Gap(12),
        if (summary != null) ...[
          SummaryCard(
            empty
                ? SummaryData(
                    summary.title,
                    pounds(0),
                    'لا توجد فواتير في الفترة',
                  )
                : summary,
            icon: AppIcons.settings,
          ),
          const Gap(12),
        ],
        if (nothing) ...const [
          InfoNote('اختر فترة أخرى لعرض بيانات التقرير.', minHeight: 64),
          Gap(12),
          AppButton('تغيير الفترة', height: 48, to: '/reports/period'),
        ] else ...[
          if (chart != null) ...[
            BarChartCard(report.chartTitle, chart),
            const Gap(12),
          ],
          if (summary != null) ...const [
            SectionTitle('تفاصيل التقرير', line: 34, bold: true),
            Gap(6),
          ],
          RowList(report.rows),
          if (report.note case final note?) ...[
            const Gap(8),
            InfoNote(note, minHeight: 86),
          ],
        ],
      ],
    );
  }
}
