import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../widgets/debt_sheet.dart';
import '../../../data/shop.dart';

/// الديون (07.01).
class DebtsScreen extends StatefulWidget {
  const DebtsScreen({super.key});

  @override
  State<DebtsScreen> createState() => _DebtsScreenState();
}

/// Which debtors the list shows.
enum _Shown {
  active('النشطون'),
  archived('المؤرشفون'),
  all('كل المديونين');

  const _Shown(this.label);

  final String label;

  bool includes(DebtorData debtor) =>
      this == all || debtor.archived == (this == archived);
}

class _DebtsScreenState extends State<DebtsScreen> {
  String _query = '';
  _Shown _shown = _Shown.active;

  void _open(DebtorData debtor, String path) {
    shop.open(debtor);
    context.go(path);
  }

  /// Opens the sheet at [path], which asks for the debtor.
  void _record(String path) => context.go(path, arguments: askDebtor);

  Future<void> _pickShown() async {
    final shown = await showAppSheet<_Shown>(
      context,
      'debtors-filter',
      (context) => AppSheet(
        title: 'عرض المديونين',
        children: [
          for (final option in _Shown.values) ...[
            ChoiceOption(
              option.label,
              selected: option == _shown,
              height: 48,
              onTap: () => Navigator.of(context).pop(option),
            ),
            const Gap(10),
          ],
        ],
      ),
    );
    if (shown != null && mounted) setState(() => _shown = shown);
  }

  @override
  Widget build(BuildContext context) {
    final debtors = [
      for (final debtor in context.shop.debtors.value)
        if (_shown.includes(debtor) &&
            found(_query, [debtor.name, debtor.phone]))
          debtor,
    ];
    return AppScaffold(
      tab: AppTab.debts,
      body: ListView(
        padding: EdgeInsets.fromLTRB(
          AppLayout.pageMargin,
          0,
          AppLayout.pageMargin,
          AppBottomNav.height + AppBottomNav.bottomGap(context) + 24,
        ),
        children: [
          const TabHeader(
            'الديـون',
            action: SizedBox(
              width: 136,
              child: CompactButton(
                'إضافة مدين',
                wide: true,
                icon: AppIcons.userPlus,
                to: '/debts/add-debtor',
              ),
            ),
          ),
          const Gap(12),
          SearchField(
            'ابحث عن مدين',
            onChanged: (text) => setState(() => _query = text),
            radius: 15,
            filterTo: '/debts/archived',
          ),
          const Gap(16),
          const _DebtsOverview(),
          const Gap(12),
          Row(
            spacing: 12,
            children: [
              Expanded(
                child: CompactButton(
                  'تسجيل دين',
                  wide: true,
                  icon: AppIcons.debt,
                  iconSize: 24,
                  height: 52,
                  kind: AppButtonKind.card,
                  onTap: () => _record('/debts/add'),
                ),
              ),
              Expanded(
                child: CompactButton(
                  'تسجيل تسديد',
                  wide: true,
                  icon: AppIcons.payment,
                  iconSize: 24,
                  height: 52,
                  kind: AppButtonKind.card,
                  onTap: () => _record('/debts/pay'),
                ),
              ),
            ],
          ),
          const Gap(16),
          Row(
            children: [
              const Expanded(
                child: SectionTitle(
                  'المديونـون',
                  size: 22,
                  line: 38,
                  bold: true,
                ),
              ),
              FilterButton(
                _shown.label,
                icon: AppIcons.down,
                iconSize: 14,
                width: 91,
                iconLast: true,
                height: 32,
                onTap: _pickShown,
              ),
            ],
          ),
          const Gap(4),
          if (debtors.isEmpty)
            const BodyText('لا توجد نتائج مطابقة', center: true, line: 48),
          for (final debtor in debtors)
            ActivityRow(
              ActivityData(
                icon: AppIcons.user,
                title: debtor.name,
                subtitle: debtor.lastActivity,
                value: '${money(debtor.balance)} ل.س',
                caption: 'الرصيد المستحق',
              ),
              height: 74,
              onTap: () => _open(debtor, '/debts/debtor'),
            ),
        ],
      ),
    );
  }
}

class _DebtsOverview extends StatelessWidget {
  const _DebtsOverview();

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final shop = context.shop;
    final small = AppText.regular(11, line: 18, color: colors.textSecondary);
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 10, 14, 6),
      decoration: BoxDecoration(
        color: colors.summary,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'إجمالي الديون المستحقة',
                      style: AppText.medium(
                        13,
                        line: 22,
                        color: colors.onSummary,
                      ),
                    ),
                    Text.rich(
                      TextSpan(
                        text: money(shop.totalDebt),
                        style: AppText.bold(
                          30,
                          line: 37,
                          color: colors.summaryValue,
                        ),
                        children: [
                          TextSpan(
                            text: '  ل.س',
                            style: AppText.medium(
                              13,
                              line: 24,
                              color: colors.onSummary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              IconTile(
                AppIcons.wallet,
                size: 48,
                iconSize: 26,
                radius: 14,
                color: colors.summaryTile,
              ),
            ],
          ),
          const Gap(8),
          Divider(height: 1, color: colors.summaryDivider),
          const Gap(5),
          IntrinsicHeight(
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('عدد المديونين', style: small),
                      Text(
                        '${shop.activeDebtors.where((d) => d.balance > 0).length}',
                        style: AppText.bold(
                          20,
                          line: 25,
                          color: colors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                VerticalDivider(
                  width: 1,
                  indent: 4,
                  endIndent: 4,
                  color: colors.summaryDivider,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('تسديدات اليوم', style: small),
                      Text(
                        pounds(shop.debtPaidToday),
                        style: AppText.bold(
                          17,
                          line: 25,
                          color: colors.onSummary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
