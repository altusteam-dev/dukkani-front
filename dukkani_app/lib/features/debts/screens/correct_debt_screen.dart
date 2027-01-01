import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';
import '../open_movement.dart';

/// تصحيح الدين (07.05).
class CorrectDebtScreen extends StatefulWidget {
  const CorrectDebtScreen({super.key});

  @override
  State<CorrectDebtScreen> createState() => _CorrectDebtScreenState();
}

class _CorrectDebtScreenState extends State<CorrectDebtScreen> with Inputs {
  final LedgerEntry _entry = openMovement.$1;

  @override
  Widget build(BuildContext context) {
    final original = _entry.amount.abs();
    final field = input('amount', original);
    final correct = amountIn(field.text);
    return AppPage(
      title: 'تصحيح الدين',
      action: AppButton(
        'اعتماد التصحيح',
        enabled: has('amount') && correct != original,
        onTap: () {
          shop.correctLedger(shop.debtor, _entry, correct);
          showNote(context, 'صُحّح الدين');
          context.go('/debts/debtor');
        },
      ),
      children: [
        ListRow(
          RowData(
            'الدين الأصلي',
            subtitle: _entry.title,
            value: pounds(original),
          ),
          height: 72,
        ),
        const Gap(10),
        AppField(label: 'القيمة الصحيحة', controller: field, number: true),
        const Gap(12),
        AppField(
          label: 'ملاحظات',
          hint: 'أدخل القيمة',
          height: 82,
          controller: input('notes'),
        ),
        const Gap(12),
        ListRow(
          RowData('فرق الدين', value: signed(correct - original, as: pounds)),
          height: 54,
        ),
        const Gap(10),
        const InfoNote(
          'يتم التصحيح من صفحة المدين دون اشتراط تعديل فاتورة البيع الأصلية.',
          minHeight: 66,
        ),
      ],
    );
  }
}
