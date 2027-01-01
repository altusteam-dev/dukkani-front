import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// تصحيح حركة مالية (09.14).
class CorrectCashMovementScreen extends StatefulWidget {
  const CorrectCashMovementScreen({super.key});

  @override
  State<CorrectCashMovementScreen> createState() =>
      _CorrectCashMovementScreenState();
}

class _CorrectCashMovementScreenState extends State<CorrectCashMovementScreen>
    with Inputs {
  final CashMove _move = shop.cashMove;

  @override
  Widget build(BuildContext context) {
    final current = (_move.correctedTo ?? _move.amount).abs();
    final field = input('amount', current);
    final change =
        (amountIn(field.text) - current) * (_move.amount < 0 ? -1 : 1);
    return AppPage(
      title: 'تصحيح حركة مالية',
      action: AppButton(
        'تأكيد التصحيح',
        enabled: amountIn(field.text) > 0 && change != 0,
        onTap: () {
          shop.correctCashMove(_move, amountIn(field.text));
          showNote(context, 'صُحّحت الحركة ${_move.id}');
          context.finish('/cash/movements', leaving: '/cash/');
        },
      ),
      children: [
        ListRow(
          RowData(
            'الحركة الأصلية',
            subtitle: _move.id,
            value: _move.account.text(_move.amount.abs()),
          ),
          height: 66,
        ),
        const Gap(8),
        AppField(label: 'المبلغ الصحيح', controller: field, number: true),
        const Gap(12),
        AppField(
          label: 'سبب التصحيح',
          hint: 'أدخل القيمة',
          height: 86,
          controller: input('reason'),
        ),
        const Gap(12),
        SummaryCard(
          SummaryData(
            'فرق التصحيح',
            signed(change, as: _move.account.text),
            'يعكس فرق الحركة الأصلية',
          ),
          icon: AppIcons.settings,
          tone: change < 0
              ? Tone.critical
              : change > 0
              ? Tone.positive
              : Tone.neutral,
        ),
        const Gap(12),
        const InfoNote(
          'يحتفظ النظام بالحركة الأصلية ويسجل أثر التصحيح دون تكرار.',
          minHeight: 64,
        ),
      ],
    );
  }
}
