import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';
import '../flows/cash_count_flow.dart';

/// تم اعتماد الجرد (09.32).
class CashCountDoneScreen extends StatelessWidget {
  const CashCountDoneScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final count = context.shop.cashCount;
    return AppPage(
      title: 'تم اعتماد الجرد',
      action: const AppButton('عرض سجل الجرد', to: '/inventory/cash-log'),
      children: [
        SummaryCard(
          SummaryData('الجرد المالي', 'تم الاعتماد', 'الجلسة ${count.id}'),
          icon: AppIcons.inventory,
          tone: Tone.positive,
        ),
        const Gap(12),
        RowList([
          for (final account in Account.values)
            if (count.difference(account) != 0)
              RowData(
                'تسوية ${account.shortLabel}',
                value: signed(
                  count.difference(account),
                  as: account == Account.dollars ? dollars : null,
                ),
                tone: differenceTone(count.difference(account)),
              ),
          RowData('صافي التسوية', value: signed(count.net, as: pounds)),
        ]),
        const Gap(8),
        const InfoNote('تم حفظ الفروق وترحيل الأرصدة الفعلية.', minHeight: 64),
      ],
    );
  }
}
