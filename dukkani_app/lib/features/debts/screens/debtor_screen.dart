import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';
import '../movement_filter.dart';

/// تفاصيل المدين (90.111).
class DebtorScreen extends StatefulWidget {
  const DebtorScreen({super.key});

  @override
  State<DebtorScreen> createState() => _DebtorScreenState();
}

class _DebtorScreenState extends State<DebtorScreen> {
  MovementFilter _filter = MovementFilter.all;

  Future<void> _pickFilter() async {
    final filter = await Navigator.of(context)
        .pushNamed<Object?>('/debts/filter', arguments: _filter);
    if (filter is MovementFilter && mounted) setState(() => _filter = filter);
  }

  @override
  Widget build(BuildContext context) {
    final debtor = context.shop.debtor;
    final movements = [
      for (final item in debtor.movements.toList().reversed)
        if (_filter.shows(item.$1)) item,
    ];
    return AppPage(
      title: 'تفاصيل المدين',
      centered: true,
      trailing: const AppIconButton(
        AppIcons.more,
        label: 'خيارات المدين',
        radius: 14,
        to: '/debts/options',
      ),
      children: [
        _Profile(debtor),
        const Gap(12),
        _BalanceCard(debtor.balance),
        const Gap(12),
        const Halves(
          CompactButton(
            'تسجيل تسديد',
            wide: true,
            icon: AppIcons.payment,
            height: 46,
            bold: true,
            to: '/debts/pay',
          ),
          CompactButton(
            'تسجيل دين',
            wide: true,
            icon: AppIcons.debtLine,
            height: 46,
            kind: AppButtonKind.card,
            to: '/debts/add',
          ),
          gap: 12,
        ),
        const Gap(10),
        const Halves(
          CompactButton(
            'كشف الحساب',
            wide: true,
            icon: AppIcons.statement,
            height: 46,
            kind: AppButtonKind.card,
            to: '/statement',
          ),
          CompactButton(
            'إعفاء من الدين',
            wide: true,
            icon: AppIcons.waiver,
            height: 46,
            kind: AppButtonKind.card,
            to: '/debts/waive',
          ),
          gap: 12,
        ),
        const Gap(16),
        Row(
          children: [
            const Expanded(
              child: SectionTitle(
                'سجل الحركـات',
                size: 22,
                line: 38,
                bold: true,
              ),
            ),
            FilterButton(
              _filter.type,
              icon: AppIcons.filter,
              height: 32,
              width: 124,
              iconLast: true,
              onTap: _pickFilter,
            ),
          ],
        ),
        const Gap(10),
        if (movements.isEmpty)
          BodyText(
            debtor.ledger.isEmpty
                ? 'لا توجد حركات بعد'
                : 'لا توجد حركات مطابقة',
            center: true,
            line: 48,
          ),
        for (final (entry, balance) in movements)
          ActivityRow(
            _activity(entry, balance),
            titleSize: 15,
            height: 75,
            onTap: () => _open(entry),
          ),
      ],
    );
  }

  /// The invoice or the return behind [entry], or the movement itself.
  void _open(LedgerEntry entry) {
    shop.open(entry);
    final source = switch (entry.kind) {
      LedgerKind.sale => shop.openSource(entry.title),
      LedgerKind.saleReturn => shop.openSource(entry.note ?? ''),
      _ => null,
    };
    context.go(source ?? '/debts/movement');
  }
}

ActivityData _activity(LedgerEntry entry, num balance) => ActivityData(
  icon: entry.kind.icon,
  title:
      '${entry.kind == LedgerKind.sale ? 'فاتورة ' : ''}${entry.title}'
      '${entry.reversed ? ' · معكوسة' : ''}',
  subtitle: '${entry.time.named} · ${entry.time.clock24}',
  value: signed(entry.amount, as: pounds),
  valueTone: entry.reversed
      ? Tone.neutral
      : switch (entry.kind) {
          LedgerKind.opening => Tone.neutral,
          LedgerKind.sale || LedgerKind.manual => Tone.critical,
          _ => entry.amount > 0 ? Tone.critical : Tone.positive,
        },
  caption: 'الرصيد: ${money(balance)}',
);

class _Profile extends StatelessWidget {
  const _Profile(this.debtor);

  final DebtorData debtor;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Row(
      children: [
        const IconTile(AppIcons.user, size: 60, iconSize: 30, radius: 18),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                debtor.name,
                style: AppText.bold(24, line: 36, color: colors.textPrimary),
              ),
              Text(
                debtor.since,
                style: AppText.regular(13, line: 24, color: colors.textHint),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _BalanceCard extends StatelessWidget {
  const _BalanceCard(this.balance);

  final num balance;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final small = AppText.medium(14, line: 24, color: colors.onSummary);
    return Container(
      constraints: const BoxConstraints(minHeight: 98),
      padding: const EdgeInsetsDirectional.only(start: 16, end: 14),
      decoration: BoxDecoration(
        color: colors.summary,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('الرصيد المستحق', style: small),
                const Gap(6),
                Text.rich(
                  TextSpan(
                    text: money(balance),
                    style: AppText.bold(
                      34,
                      line: 43,
                      color: colors.summaryValue,
                    ),
                    children: [TextSpan(text: '  ل.س', style: small)],
                  ),
                ),
              ],
            ),
          ),
          IconTile(
            AppIcons.wallet,
            size: 54,
            iconSize: 28,
            radius: 16,
            color: colors.summaryTile,
          ),
        ],
      ),
    );
  }
}
