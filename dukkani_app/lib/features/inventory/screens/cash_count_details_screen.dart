import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';
import '../flows/cash_count_flow.dart';

/// تفاصيل الجرد المالي (09.45).
class CashCountDetailsScreen extends StatelessWidget {
  const CashCountDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final count = context.shop.cashCount;
    return AppPage(
      title: 'تفاصيل الجرد المالي',
      action: const AppButton('تصحيح الجرد', to: '/inventory/cash-correct'),
      children: [
        SummaryCard(
          SummaryData(
            'الجلسة ${count.id}',
            signed(count.net, as: pounds),
            'معتمد · ${count.time.named}',
          ),
          icon: AppIcons.inventory,
        ),
        const Gap(12),
        RowList([
          for (final account in Account.values)
            RowData(
              account.shortLabel,
              subtitle:
                  '${accountMoney(account, count.expected)} ← '
                  '${accountMoney(account, count.actual)}',
              value: signed(
                count.difference(account),
                as: account == Account.dollars ? dollars : null,
              ),
              tone: differenceTone(count.difference(account)),
            ),
        ], height: 66),
        const Gap(8),
        ListRow(RowData('سعر التقييم', value: rateText(count.rate))),
        const Gap(8),
        InfoNote(
          'حالة المطابقة: ${count.matches ? 'مطابق' : 'غير مطابق'}.',
          minHeight: 64,
        ),
        const Gap(12),
        ListRow(
          RowData(
            'حركات التسوية المرتبطة',
            onTap: () {
              shop.reportPeriod.value = Period(
                count.time.named,
                count.time,
                count.time,
              );
              context.go('/cash/movements');
            },
          ),
        ),
      ],
    );
  }
}
