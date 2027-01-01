import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../data/count_settings.dart';
import '../widgets/count_gate.dart';
import '../../../data/shop.dart';

/// الجرد (09.29).
class InventoryScreen extends StatelessWidget {
  const InventoryScreen({super.key});

  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
    valueListenable: countSettings,
    builder: (context, settings, _) => _page(context.shop, settings),
  );

  Widget _page(Shop shop, CountSettings settings) {
    final waiting = shop.productCounts.value.where((c) => !c.approved);
    return AppPage(
      title: 'الجرد',
      children: [
        SummaryCard(
          SummaryData(
            'يوم العمل الحالي',
            now().named,
            'الدوام: ${shop.workHours.$1} — ${shop.workHours.$2}',
          ),
          icon: AppIcons.inventory,
        ),
        const Gap(12),
        if (!settings.cash && !settings.products) ...const [
          Gap(20),
          CountOffMessage('الجرد غير مفعّل'),
          CountSettingsButton(),
          Gap(20),
        ] else ...[
          SectionTitle('بدء جرد', line: 34, bold: true),
          const Gap(6),
          RowList([
            RowData(
              'جرد الصندوق',
              subtitle: settings.cash ? 'مطابقة الأرصدة المالية' : 'غير مفعّل',
              to: '/inventory/cash',
            ),
            RowData(
              'جرد المنتجات',
              subtitle: settings.products
                  ? 'مطابقة الكميات الفعلية'
                  : 'غير مفعّل',
              to: '/inventory/products',
            ),
          ], height: 66),
          const Gap(8),
        ],
        SectionTitle('الجلسات والسجلات', line: 34, bold: true),
        const Gap(6),
        RowList([
          if (settings.products && waiting.isNotEmpty)
            RowData(
              'جلسة جرد معلقة',
              subtitle:
                  '${waiting.first.title.replaceFirst('جرد ', '')} · '
                  '${waiting.first.done.length} من '
                  '${waiting.first.lines.length} منتجاً',
              to: '/inventory/pending',
            ),
          RowData(
            'سجل الجرد المالي',
            subtitle: 'الجلسات والتسويات السابقة',
            to: '/inventory/cash-log',
          ),
          RowData(
            'سجل جرد المنتجات',
            subtitle: 'الكميات والفروق',
            to: '/inventory/products-log',
          ),
          RowData(
            'أيام العمل',
            subtitle: 'سجلات الافتتاح والإغلاق',
            to: '/inventory/work-days',
          ),
        ], height: 66),
      ],
    );
  }
}
