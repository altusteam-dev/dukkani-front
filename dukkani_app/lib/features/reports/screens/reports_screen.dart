import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';
import '../report.dart';
import '../widgets/shop_period_field.dart';

/// التقارير والإحصائيات (08.01).
class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final shop = context.shop;
    return AppPage(
      title: 'التقارير والإحصائيات',
      children: [
        const ShopPeriodField(),
        const Gap(12),
        SummaryCard(shop.salesSummary, icon: AppIcons.settings),
        const Gap(12),
        BarChartCard('حركة المبيعات', shop.salesChart),
        const Gap(12),
        SectionTitle('التقارير', line: 34, bold: true),
        const Gap(6),
        RowList([
          RowData('تقرير المبيعات', to: '/reports/sales'),
          RowData('الأرباح والخسائر', to: '/reports/profit'),
          RowData('المشتريات', to: '/reports/purchases'),
          RowData('المخزون', to: '/reports/stock'),
          RowData('الديون والتسديدات', to: '/reports/debts'),
          RowData('المصروفات', to: '/reports/expenses'),
          RowData('المرتجعات والاستبدال', to: '/reports/returns'),
          RowData('السيولة والأرصدة', to: '/reports/cash'),
          RowData(
            'المنتجات الأكثر والأقل مبيعاً',
            to: '/reports/best-products',
          ),
          RowData('إحصاءات التصنيفات', to: '/reports/categories'),
          RowData('تقارير الجرد والتسويات', to: '/reports/inventory'),
        ]),
      ],
    );
  }
}
