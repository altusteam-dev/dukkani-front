import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';
import '../open_movement.dart';

/// عكس حركة الدين (07.07).
class ReverseDebtScreen extends StatefulWidget {
  const ReverseDebtScreen({super.key});

  @override
  State<ReverseDebtScreen> createState() => _ReverseDebtScreenState();
}

class _ReverseDebtScreenState extends State<ReverseDebtScreen> with Inputs {
  final LedgerEntry _entry = openMovement.$1;

  @override
  Widget build(BuildContext context) => AppPage(
    title: 'عكس حركة الدين',
    action: AppButton.danger(
      'تأكيد العكس',
      enabled: !_entry.reversed,
      onTap: () {
        shop.reverseLedger(shop.debtor, _entry);
        showNote(context, 'عُكست الحركة');
        context.go('/debts/debtor');
      },
    ),
    children: [
      ListRow(
        RowData(
          'الحركة المحددة',
          subtitle: _entry.title,
          value: pounds(_entry.amount.abs()),
        ),
        height: 72,
      ),
      const Gap(10),
      const InfoNote(
        'يعكس مبلغ القبض ويعيد أثره إلى رصيد المدين دون تكرار المبيعات.',
        tone: Tone.caution,
        minHeight: 66,
      ),
      const Gap(12),
      AppField(
        label: 'ملاحظات',
        hint: 'أدخل القيمة',
        height: 82,
        controller: input('notes'),
      ),
    ],
  );
}
