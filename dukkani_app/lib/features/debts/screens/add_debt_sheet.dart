import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';
import '../widgets/debt_sheet.dart';

/// تسجيل دين (07.02).
class AddDebtSheet extends StatefulWidget {
  const AddDebtSheet({super.key});

  @override
  State<AddDebtSheet> createState() => _AddDebtSheetState();
}

class _AddDebtSheetState extends State<AddDebtSheet> with Inputs {
  void _save(DebtorData debtor, DebtAmount debt) {
    final lent = debt.type == 1;
    shop.addToLedger(
      debtor,
      LedgerEntry(
        LedgerKind.manual,
        debt.pounds,
        now(),
        note: has('notes') ? text('notes') : null,
      ),
    );
    // Money lent now leaves the cash box. An older debt does not touch it.
    if (lent) {
      shop.moveCash(
        CashKind.debt,
        'إقراض',
        Account.pounds,
        -debt.pounds,
        note: debtor.name,
      );
    }
    showNote(context, 'سُجّل دين ${pounds(debt.pounds)}');
  }

  @override
  Widget build(BuildContext context) => DebtSheet(
    title: 'تسجيل دين',
    icon: AppIcons.debt,
    typeLabel: 'نوع الدين',
    types: const ['دين سابق', 'إقراض جديد'],
    amountLabel: 'مبلغ الدين',
    resultLabel: 'الرصيد بعد العملية',
    lowersDebt: false,
    confirmLabel: 'تسجيل الدين',
    onConfirm: _save,
    afterTypes: const [
      Gap(4),
      DebtHint('الدين السابق لا يؤثر على المبيعات أو الصندوق.'),
    ],
    afterAmount: [
      const Gap(6),
      AppField(
        label: 'الملاحظات (اختياري)',
        hint: 'أضف تفاصيل الدين...',
        controller: input('notes'),
        height: 46,
        dense: true,
        bordered: true,
      ),
    ],
  );
}
