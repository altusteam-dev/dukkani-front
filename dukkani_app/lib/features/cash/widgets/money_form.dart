import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// Puts money in or takes it out: إيداع (09.09) and سحب (09.10).
class MoneyForm extends StatefulWidget {
  const MoneyForm({super.key, required this.deposit});

  final bool deposit;

  @override
  State<MoneyForm> createState() => _MoneyFormState();
}

class _MoneyFormState extends State<MoneyForm> with Inputs {
  bool _shamCash = false;
  bool _dollars = false;

  Account get _account => _shamCash
      ? Account.sham
      : _dollars
      ? Account.dollars
      : Account.pounds;

  void _save() {
    final reason = text('reason');
    shop.moveCash(
      widget.deposit ? CashKind.deposit : CashKind.withdraw,
      widget.deposit
          ? 'إيداع $reason'
          : reason.startsWith('سحب')
          ? reason
          : 'سحب $reason',
      _account,
      widget.deposit ? number('amount') : -number('amount'),
      time: momentIn(text('date')),
      note: text('notes'),
    );
    showNote(context, widget.deposit ? 'سُجّل الإيداع' : 'سُجّل السحب');
    context.go('/cash');
  }

  @override
  Widget build(BuildContext context) {
    final deposit = widget.deposit;
    final reasons = deposit
        ? FieldOptions.depositReasons
        : FieldOptions.withdrawReasons;
    final balance = context.shop.balance(_account);
    final short = !deposit && number('amount') > balance;
    return AppPage(
      title: deposit ? 'إيداع أموال' : 'سحب أموال',
      action: AppButton(
        deposit ? 'تأكيد الإيداع' : 'تأكيد السحب',
        enabled: number('amount') > 0 && !short,
        onTap: _save,
      ),
      children: [
        const FieldLabel('وسيلة الدفع', line: 28),
        const Gap(6),
        ChoiceGroup(
          const [Choice('نقد'), Choice('شام كاش')],
          selected: _shamCash ? 1 : 0,
          onChanged: (index) => setState(() => _shamCash = index == 1),
        ),
        const Gap(12),
        // شام كاش holds pounds only.
        InPlace(
          value: _shamCash,
          child: _shamCash
              ? null
              : Stacked([
                  const FieldLabel('العملة', line: 28),
                  const Gap(6),
                  ChoiceGroup(
                    const [Choice('ليرة سورية'), Choice('دولار')],
                    selected: _dollars ? 1 : 0,
                    onChanged: (index) => setState(() => _dollars = index == 1),
                  ),
                  const Gap(12),
                ]),
        ),
        AppField(
          label: 'المبلغ *',
          hint: '0',
          controller: input('amount'),
          number: true,
        ),
        const Gap(12),
        AppField.picker(
          label: 'السبب',
          options: reasons,
          controller: input('reason', reasons.first),
        ),
        const Gap(12),
        AppField.picker(
          label: 'التاريخ',
          controller: input('date', now().numeric),
          isDate: true,
        ),
        const Gap(12),
        AppField(
          label: 'ملاحظات',
          hint: 'أدخل القيمة',
          height: 86,
          controller: input('notes'),
        ),
        const Gap(12),
        InfoNote(
          short ? 'المبلغ أكبر من الرصيد المتوفر: ${_account.text(balance)}.' : 'تسجل الحركة في رصيد الوسيلة المختارة دون احتسابها كمبيعات أو مصروف تشغيل.',
          tone: short ? Tone.critical : Tone.neutral,
          minHeight: 86,
        ),
      ],
    );
  }
}
