import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';
import '../open_movement.dart';

/// تصحيح التسديد (07.06).
class CorrectPaymentScreen extends StatefulWidget {
  const CorrectPaymentScreen({super.key});

  @override
  State<CorrectPaymentScreen> createState() => _CorrectPaymentScreenState();
}

class _CorrectPaymentScreenState extends State<CorrectPaymentScreen>
    with Inputs {
  final LedgerEntry _entry = openMovement.$1;
  final DebtorData _debtor = shop.debtor;

  @override
  Widget build(BuildContext context) {
    final original = _entry.amount.abs();
    final field = input('amount', original);
    final change = amountIn(field.text) - original;
    final left = _debtor.balance - change;
    return AppPage(
      title: 'تصحيح التسديد',
      action: AppButton(
        'اعتماد التصحيح',
        enabled: has('amount') && change != 0 && left >= 0,
        onTap: () {
          shop.correctLedger(_debtor, _entry, original + change);
          showNote(context, 'صُحّح التسديد');
          context.go('/debts/debtor');
        },
      ),
      children: [
        ListRow(RowData('التسديد السابق', value: money(original)), height: 54),
        const Gap(10),
        AppField(label: 'التسديد الصحيح', controller: field, number: true),
        const Gap(12),
        RowList(
          [
            RowData('فرق رصيد القبض', value: signed(change)),
            RowData('فرق الدين', value: signed(-change)),
          ],
          height: 54,
          gap: 10,
        ),
        const Gap(10),
        SummaryCard(
          SummaryData(
            'الدين بعد التصحيح',
            signed(left, plus: false, as: pounds),
            '',
          ),
        ),
        const Gap(12),
        const InfoNote(
          'يحتفظ النظام بالحركة الأصلية ومرجع التصحيح.',
          minHeight: 66,
        ),
      ],
    );
  }
}
