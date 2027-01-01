import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// تصحيح الجرد (09.41).
class CorrectCashCountScreen extends StatefulWidget {
  const CorrectCashCountScreen({super.key});

  @override
  State<CorrectCashCountScreen> createState() => _CorrectCashCountScreenState();
}

class _CorrectCashCountScreenState extends State<CorrectCashCountScreen>
    with Inputs {
  final CashCount _count = shop.cashCount;

  /// The account that did not match, or the pounds.
  late final Account _first = Account.values.firstWhere(
    (account) => _count.difference(account) != 0,
    orElse: () => Account.pounds,
  );

  Account get _account => Account.values.firstWhere(
    (account) => account.label == text('account'),
    orElse: () => _first,
  );

  @override
  Widget build(BuildContext context) {
    input('account', _first.label);
    final before = _count.actual[_account.index];
    final field = input('actual', before);
    final change = amountIn(field.text) - before;
    return AppPage(
      title: 'تصحيح الجرد',
      action: AppButton(
        'اعتماد التصحيح',
        enabled: has('actual') && change != 0,
        onTap: () {
          shop.correctCashCount(_count, _account, amountIn(field.text));
          showNote(context, 'صُحّح الجرد ${_count.id}');
          context.go('/inventory/cash-log');
        },
      ),
      children: [
        ListRow(RowData('الجلسة الأصلية', value: _count.id)),
        const Gap(8),
        AppField.picker(
          label: 'الرصيد',
          options: [for (final account in Account.values) account.label],
          controller: input('account'),
          onPicked: (_) => field.text = money(_count.actual[_account.index]),
        ),
        const Gap(12),
        AppField(
          label: 'الرصيد الفعلي الصحيح',
          controller: field,
          number: true,
        ),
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
            signed(change, as: _account.text),
            'حركة تسوية موثقة',
          ),
          icon: AppIcons.inventory,
        ),
        const Gap(12),
        const InfoNote('لا يعدل التصحيح الفواتير الأصلية.', minHeight: 64),
      ],
    );
  }
}
