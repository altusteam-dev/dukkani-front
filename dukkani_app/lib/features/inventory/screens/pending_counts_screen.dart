import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// جلسات الجرد المعلقة (09.38).
class PendingCountsScreen extends StatefulWidget {
  const PendingCountsScreen({super.key});

  @override
  State<PendingCountsScreen> createState() => _PendingCountsScreenState();
}

class _PendingCountsScreenState extends State<PendingCountsScreen> {
  int? _number;

  void _drop(ProductCount count) {
    shop.productCounts.value = [
      for (final item in shop.productCounts.value)
        if (item.number != count.number) item,
    ];
    showNote(context, 'ألغيت الجلسة ${count.id}');
  }

  void _resume(ProductCount count) => context.finish(
    '/inventory/products-list',
    leaving: '/inventory/pending',
    arguments: count,
  );

  @override
  Widget build(BuildContext context) {
    final waiting = [
      for (final count in context.shop.productCounts.value)
        if (!count.approved) count,
    ];
    final chosen =
        waiting.where((c) => c.number == _number).firstOrNull ??
        waiting.firstOrNull;
    return AppPage(
      title: 'جلسات الجرد المعلقة',
      children: [
        if (waiting.isEmpty)
          const BodyText('لا توجد جلسات معلقة', center: true, line: 48),
        for (final count in waiting) ...[
          ListRow(
            RowData(
              count.title,
              subtitle:
                  '${count.time.named} · '
                  '${count.done.length} من ${count.lines.length}',
              value:
                  '${(count.done.length * 100 / count.lines.length).round()}%',
            ),
            height: 66,
            selected: waiting.length > 1 && count == chosen,
            onTap: waiting.length > 1
                ? () => setState(() => _number = count.number)
                : () => _resume(count),
          ),
          const Gap(8),
        ],
        if (chosen != null) ...[
          AppButton('استئناف الجرد', height: 48, onTap: () => _resume(chosen)),
          const Gap(12),
          AppButton.danger(
            'إلغاء الجلسة',
            height: 48,
            onTap: () => _drop(chosen),
          ),
          const Gap(12),
        ],
        const InfoNote('تعليق الجرد لا يغير أرصدة المنتجات.', minHeight: 64),
      ],
    );
  }
}
