import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../widgets/debt_sheet.dart';
import '../../../data/shop.dart';

/// تسجيل تسديد (07.03)، بالليرة أو بالدولار (07.08) في المكان نفسه.
class PayDebtSheet extends StatefulWidget {
  const PayDebtSheet({super.key, this.dollars = false});

  /// Opens in dollars.
  final bool dollars;

  @override
  State<PayDebtSheet> createState() => _PayDebtSheetState();
}

class _PayDebtSheetState extends State<PayDebtSheet> {
  bool _shamCash = false;

  void _save(DebtorData debtor, DebtAmount payment) {
    final account = _shamCash
        ? Account.sham
        : payment.dollars
        ? Account.dollars
        : Account.pounds;
    shop.payDebt(
      debtor,
      payment.pounds,
      account,
      account == Account.dollars ? payment.given : payment.pounds,
    );
    showNote(context, 'سُجّل تسديد ${pounds(payment.pounds)}');
  }

  @override
  Widget build(BuildContext context) => DebtSheet(
    title: 'تسجيل تسديد',
    icon: AppIcons.payment,
    typeLabel: 'نوع التسديد',
    types: const ['تسديد جزئي', 'تسديد كامل'],
    amountLabel: 'مبلغ التسديد',
    currencyPicker: true,
    dollars: widget.dollars,
    resultLabel: 'الدين المتبقي',
    confirmLabel: 'تأكيد التسديد',
    onConfirm: _save,
    afterAmount: [
      const Gap(14),
      const FieldLabel('وسيلة الدفع', size: 13, line: 22),
      const Gap(4),
      _PaymentMethods(
        selected: _shamCash ? 1 : 0,
        onChanged: (index) => setState(() => _shamCash = index == 1),
      ),
      const Gap(10),
      const DebtHint('يُحتسب التسديد بالعملة وسعر الصرف المطبّق.'),
    ],
  );
}

class _PaymentMethods extends StatelessWidget {
  const _PaymentMethods({required this.selected, required this.onChanged});

  final int selected;
  final ValueChanged<int> onChanged;

  static const _methods = [
    ('نقدي', AppIcons.cash),
    ('شام كاش', AppIcons.wallet),
  ];

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Row(
      spacing: 12,
      children: [
        for (final (i, (label, icon)) in _methods.indexed)
          Expanded(
            child: Semantics(
              selected: i == selected,
              child: TapSurface(
                color: i == selected ? colors.warning.background : colors.card,
                radius: 12,
                borderColor: i == selected ? colors.brand : colors.fieldBorder,
                onTap: () => onChanged(i),
                child: Container(
                  constraints: const BoxConstraints(minHeight: 48),
                  padding: const EdgeInsetsDirectional.only(start: 15, end: 9),
                  child: Row(
                    children: [
                      AppIcon(icon, size: 20, color: colors.icon),
                      Expanded(
                        child: Text(
                          label,
                          textAlign: TextAlign.center,
                          style: AppText.medium(
                            14,
                            line: 24,
                            color: colors.textPrimary,
                          ),
                        ),
                      ),
                      if (i == selected)
                        AppIcon(AppIcons.check, size: 14, color: colors.icon)
                      else
                        const SizedBox(width: 14),
                    ],
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
