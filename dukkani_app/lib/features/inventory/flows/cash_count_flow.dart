import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// جرد الصندوق (09.30) ثم مراجعة الفروق (09.31).
class CashCountFlow extends StatefulWidget {
  const CashCountFlow({super.key, this.step = 0});

  /// Step to open on.
  final int step;

  @override
  State<CashCountFlow> createState() => _CashCountFlowState();
}

class _CashCountFlowState extends State<CashCountFlow> with Inputs {
  static String _name(Account account) => 'actual${account.index}';

  @override
  void initState() {
    super.initState();
    for (final account in Account.values) {
      input(_name(account), shop.balance(account));
    }
    input('rate', rateText(shop.rate.value.value));
  }

  CashCount get _count => CashCount(
    number: shop.nextCashCount,
    time: now(),
    expected: shop.balances,
    actual: [for (final a in Account.values) number(_name(a))],
    rate: number('rate'),
  );

  @override
  Widget build(BuildContext context) {
    context.shop;
    return StepFlow(
      count: 2,
      initial: widget.step,
      barHeight: 5,
      steps: [_countStep(), _reviewStep(_count)],
    );
  }

  FlowStep _countStep() => FlowStep(
    title: 'جرد الصندوق',
    number: 1,
    action: NextStepButton(
      'مراجعة الفروق',
      enabled: Account.values.every((a) => has(_name(a))) && number('rate') > 0,
    ),
    children: [
      const Gap(8),
      const InfoNote(
        'أدخل الأرصدة الفعلية لكل عملة ووسيلة بصورة مستقلة.',
        minHeight: 64,
      ),
      const Gap(12),
      for (final account in Account.values) ...[
        SectionTitle(account.shortLabel, line: 34, bold: true),
        const Gap(6),
        ListRow(
          RowData(
            'الرصيد المتوقع',
            value: signed(shop.balance(account), plus: false, as: account.text),
          ),
        ),
        const Gap(8),
        AppField(
          label: account == Account.sham
              ? 'رصيد المحفظة الفعلي'
              : 'الرصيد الفعلي',
          controller: input(_name(account)),
          number: true,
        ),
        const Gap(12),
      ],
      AppField(label: 'سعر التقييم', controller: input('rate'), number: true),
    ],
  );

  FlowStep _reviewStep(CashCount count) {
    final net = count.net;
    final matches = count.matches;
    return FlowStep(
      title: 'مراجعة الجرد المالي',
      number: 2,
      action: FinishFlowButton(
        'اعتماد التسوية',
        to: '/inventory/cash-done',
        leaving: '/inventory/cash',
        onFinish: () => shop.addCashCount(count),
      ),
      children: [
        const Gap(8),
        SummaryCard(
          SummaryData(
            'حالة الجلسة',
            matches ? 'مطابق' : 'غير مطابق',
            matches
                ? 'كل الأرصدة الفعلية مطابقة للمتوقع'
                : net == 0
                ? 'رغم أن صافي الفرق الكلي يساوي صفراً'
                : 'صافي الفرق ${signed(net, as: pounds)}',
          ),
          icon: AppIcons.inventory,
          tone: matches ? Tone.positive : Tone.critical,
        ),
        const Gap(12),
        RowList([
          for (final account in Account.values)
            RowData(
              account.shortLabel,
              subtitle:
                  'المتوقع ${accountMoney(account, count.expected)} · '
                  'الفعلي ${accountMoney(account, count.actual)}',
              value: signed(
                count.difference(account),
                as: account == Account.dollars ? dollars : null,
              ),
              tone: differenceTone(count.difference(account)),
            ),
        ], height: 66),
        const Gap(8),
        const SectionTitle('الإجمالي بالمعادل', line: 34, bold: true),
        const Gap(6),
        RowList([
          RowData(
            'إجمالي المتوقع',
            value: pounds(CashCount.worth(count.expected, count.rate)),
          ),
          RowData(
            'إجمالي الفعلي',
            value: pounds(CashCount.worth(count.actual, count.rate)),
          ),
          RowData('صافي الفرق', value: signed(net, as: pounds)),
          RowData('سعر التقييم', value: rateText(count.rate)),
        ]),
        const Gap(8),
        AppField(
          label: 'ملاحظات',
          hint: 'أدخل القيمة',
          height: 86,
          controller: input('notes'),
        ),
        const Gap(12),
        const InfoNote(
          'تسجل فروق كل رصيد مستقلة، ولا تعد أرباح بيع أو مرتجعات.',
          minHeight: 64,
        ),
      ],
    );
  }
}

/// The part of [amounts] that is in [account], such as 10,000 or \$40.
String accountMoney(Account account, List<num> amounts) => signed(
  amounts[account.index],
  plus: false,
  as: account == Account.dollars ? dollars : null,
);

/// Red for what is missing and green for what is extra.
Tone differenceTone(num difference) => difference < 0
    ? Tone.critical
    : difference > 0
    ? Tone.positive
    : Tone.neutral;
