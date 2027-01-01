import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';
import '../widgets/debt_sheet.dart';

/// إعفاء من الدين (07.04).
class WaiveDebtSheet extends StatefulWidget {
  const WaiveDebtSheet({super.key});

  @override
  State<WaiveDebtSheet> createState() => _WaiveDebtSheetState();
}

class _WaiveDebtSheetState extends State<WaiveDebtSheet> with Inputs {
  @override
  Widget build(BuildContext context) => DebtSheet(
    title: 'إعفاء من الدين',
    icon: AppIcons.heart,
    typeLabel: 'نوع الإعفاء',
    types: const ['إعفاء جزئي', 'إعفاء كامل'],
    amountLabel: 'مبلغ الإعفاء',
    resultLabel: 'الدين المتبقي',
    confirmLabel: 'تأكيد الإعفاء',
    onConfirm: (debtor, waiver) {
      shop.addToLedger(
        debtor,
        LedgerEntry(
          LedgerKind.waiver,
          -waiver.pounds,
          now(),
          note: has('reason') ? text('reason') : null,
        ),
      );
      showNote(context, 'سُجّل إعفاء ${pounds(waiver.pounds)}');
    },
    afterAmount: [
      const Gap(10),
      AppField(
        label: 'سبب الإعفاء (اختياري)',
        hint: 'اكتب سبب الإعفاء...',
        controller: input('reason'),
        height: 46,
        dense: true,
        bordered: true,
      ),
    ],
    beforeConfirm: const [
      Gap(10),
      DebtHint(
        'الإعفاء يُسجل خسارة مستقلة ولا يُحتسب تحصيلًا نقديًا.',
        warning: true,
      ),
    ],
  );
}
