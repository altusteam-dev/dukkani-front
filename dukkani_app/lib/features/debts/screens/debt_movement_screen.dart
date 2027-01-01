import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';
import '../open_movement.dart';

/// تفاصيل حركة الدين (07.09).
class DebtMovementScreen extends StatelessWidget {
  const DebtMovementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    context.shop;
    final (entry, balance) = openMovement;
    final paid = entry.kind == LedgerKind.payment;
    final method = entry.method ?? Account.pounds.method;
    return AppPage(
      title: 'تفاصيل حركة الدين',
      children: [
        SummaryCard(
          SummaryData(
            entry.reversed ? '${entry.title} · معكوسة' : entry.title,
            pounds(entry.amount.abs()),
            '${entry.time.named} · ${entry.time.clock24}',
          ),
        ),
        const Gap(12),
        RowList(
          [
            RowData('الرصيد السابق', value: money(balance - entry.effect)),
            RowData('الرصيد بعد العملية', value: money(balance)),
            if (paid) RowData('وسيلة القبض', value: method.split(' — ').first),
            RowData(
              'العملة',
              value: method.contains('دولار') ? 'دولار' : 'ليرة سورية',
            ),
            if (entry.note case final note? when note.isNotEmpty)
              RowData('ملاحظات', value: note),
          ],
          height: 54,
          gap: 10,
        ),
        const Gap(10),
        if (!entry.reversed) ...[
          if (paid)
            const AppButton.card('تصحيح التسديد', to: '/debts/correct-payment')
          else if (entry.amount > 0)
            const AppButton.card('تصحيح الدين', to: '/debts/correct'),
          const Gap(12),
          const AppButton.danger(
            'عكس الحركة',
            height: 48,
            to: '/debts/reverse',
          ),
        ],
      ],
    );
  }
}
