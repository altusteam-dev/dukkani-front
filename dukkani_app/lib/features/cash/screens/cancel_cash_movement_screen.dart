import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// إلغاء الحركة المالية (09.15).
class CancelCashMovementScreen extends StatefulWidget {
  const CancelCashMovementScreen({super.key});

  @override
  State<CancelCashMovementScreen> createState() =>
      _CancelCashMovementScreenState();
}

class _CancelCashMovementScreenState extends State<CancelCashMovementScreen>
    with Inputs {
  final CashMove _move = shop.cashMove;

  @override
  Widget build(BuildContext context) => AppPage(
    title: 'إلغاء الحركة المالية',
    action: AppButton.danger(
      'تأكيد الإلغاء',
      enabled: !_move.cancelled,
      onTap: () {
        shop.cancelCashMove(_move);
        showNote(context, 'ألغيت الحركة ${_move.id}');
        context.finish('/cash/movements', leaving: '/cash/');
      },
    ),
    children: [
      SummaryCard(
        SummaryData(
          '${_move.title} ${_move.id}',
          _move.account.text(_move.amount.abs()),
          'الحركة المحددة',
        ),
        icon: AppIcons.settings,
        tone: Tone.critical,
      ),
      const Gap(12),
      const InfoNote(
        'سيعكس أثر الحركة مرة واحدة مع حفظ مرجع الإلغاء.',
        tone: Tone.caution,
        minHeight: 64,
      ),
      const Gap(12),
      AppField(
        label: 'ملاحظة',
        hint: 'أدخل القيمة',
        height: 86,
        controller: input('note'),
      ),
    ],
  );
}
