import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// تفاصيل الحركة (09.16).
class CashMovementScreen extends StatelessWidget {
  const CashMovementScreen({super.key});

  static String _kind(CashMove move) => switch (move.kind) {
    CashKind.sale => 'بيع',
    CashKind.purchase => 'شراء',
    CashKind.debt => 'تسديد دين',
    CashKind.refund => 'مرتجع',
    CashKind.expense => 'مصروف',
    CashKind.deposit => 'إيداع',
    CashKind.withdraw => 'سحب',
    CashKind.count => 'تسوية جرد',
    CashKind.conversion => 'تحويل عملة',
    CashKind.correction => 'تصحيح',
  };

  @override
  Widget build(BuildContext context) {
    final move = context.shop.cashMove;
    final open = move.isManual && !move.cancelled;
    return AppPage(
      title: 'تفاصيل الحركة',
      children: [
        SummaryCard(
          SummaryData(
            move.cancelled ? '${move.title} · ملغاة' : move.title,
            signed(move.amount, as: move.account.text),
            'الحركة ${move.id} · ${move.time.numeric}',
          ),
          icon: AppIcons.settings,
          tone: move.amount < 0 ? Tone.critical : Tone.positive,
        ),
        const Gap(12),
        RowList([
          RowData('نوع الحركة', value: _kind(move)),
          RowData(
            'الوسيلة',
            value: move.account == Account.sham ? 'شام كاش' : 'نقد',
          ),
          RowData(
            'العملة',
            value: move.account == Account.dollars ? 'دولار' : 'ليرة سورية',
          ),
          if (move.reference.isNotEmpty)
            RowData('المرجع', value: move.reference),
          if (move.note.isNotEmpty) RowData('السبب', value: move.note),
          if (move.correctedTo case final right?)
            RowData('المبلغ بعد التصحيح', value: money(right.abs())),
          RowData('الرصيد قبل الحركة', value: signed(move.before, plus: false)),
          RowData(
            'الرصيد بعد الحركة',
            value: signed(move.before + move.amount, plus: false),
          ),
        ]),
        if (open) ...[
          const Gap(8),
          const AppButton.card('تصحيح الحركة', to: '/cash/correct'),
          const Gap(12),
          const AppButton.danger(
            'إلغاء الحركة',
            height: 48,
            to: '/cash/cancel',
          ),
        ],
      ],
    );
  }
}
