import 'package:material_ui/material_ui.dart';

import '../../core/widgets/kit.dart';
import '../purchases/purchases_section.dart';
import '../returns/returns_section.dart';
import '../sales/sales_section.dart';
import 'date_filter_sheet.dart';
import 'invoice_section.dart';
import '../../data/shop.dart';
import '../products/widgets/scan_product.dart';

/// الفواتير: المبيعات (03.01) والمشتريات (05.01) والمرتجعات (06.01).
/// The three sections slide under one header.
class InvoicesScreen extends StatefulWidget {
  const InvoicesScreen({super.key, this.section});

  /// Section to open on. Without it, the last one asked for.
  final int? section;

  @override
  State<InvoicesScreen> createState() => _InvoicesScreenState();
}

class _InvoicesScreenState extends State<InvoicesScreen> {
  static final _sections = [salesSection, purchasesSection, returnsSection];

  late int _current = widget.section ?? invoiceSection.value;

  @override
  Widget build(BuildContext context) {
    final section = _sections[_current];
    return AppScaffold(
      tab: AppTab.invoices,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppLayout.pageMargin,
            ),
            child: TabHeader(
              'الفـواتيـر',
              action: SizedBox(
                width: 136,
                child: CompactButton(
                  section.newLabel,
                  icon: section.newIcon,
                  to: section.newTo,
                  wide: true,
                ),
              ),
            ),
          ),
          const Gap(12),
          Expanded(
            child: SlidingTabs.fill(
              margin: AppLayout.pageMargin,
              labels: [for (final section in _sections) section.label],
              initial: _current,
              controller: invoiceSection,
              onChanged: (index) => setState(() => _current = index),
              children: [
                for (final section in _sections) _SectionList(section),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionList extends StatefulWidget {
  const _SectionList(this.section);

  final InvoiceSection section;

  @override
  State<_SectionList> createState() => _SectionListState();
}

class _SectionListState extends State<_SectionList> with Inputs {
  Period _period = listPeriod(datePeriods.first);
  late String _state = widget.section.allStates;

  Future<void> _pickPeriod() async {
    final period = await Navigator.of(context)
        .pushNamed<Object?>(widget.section.periodTo, arguments: _period);
    if (period is Period && mounted) setState(() => _period = period);
  }

  Future<void> _pickState() async {
    final state = await Navigator.of(context)
        .pushNamed<Object?>(widget.section.stateTo, arguments: _state);
    if (state is String && mounted) setState(() => _state = state);
  }

  Future<void> _scan() async {
    final product = await scanProduct(context);
    if (product != null) input('search').text = product.name;
  }

  void _showAll() => setState(() {
    input('search').clear();
    _state = widget.section.allStates;
    _period = listPeriod('كل التواريخ');
  });

  @override
  Widget build(BuildContext context) {
    final shop = context.shop;
    final section = widget.section;
    final search = input('search');
    final filtered = has('search') || _state != section.allStates;
    final entries = [
      for (final entry in section.entries(shop))
        if (_period.contains(entry.time) &&
            (_state == section.allStates || entry.state == _state) &&
            found(search.text, entry.words))
          entry,
    ]..sort((a, b) => b.time.compareTo(a.time));
    final days = <DateTime, List<InvoiceEntry>>{};
    for (final entry in entries) {
      (days[dayOf(entry.time)] ??= []).add(entry);
    }
    final (one, few) = section.noun;
    final whole = section.total;
    return ListView(
      primary: false,
      padding: EdgeInsets.fromLTRB(
        AppLayout.pageMargin,
        0,
        AppLayout.pageMargin,
        AppBottomNav.height + AppBottomNav.bottomGap(context) + 24,
      ),
      children: [
        SearchField(
          section.searchHint,
          controller: search,
          scanTo: '/sale/lookup',
          onScan: _scan,
          radius: 15,
        ),
        const Gap(12),
        Row(
          spacing: 8,
          children: [
            Expanded(
              child: FilterButton(
                _period.label,
                icon: AppIcons.calendarLine,
                onTap: _pickPeriod,
              ),
            ),
            Expanded(
              child: FilterButton(
                _state,
                icon: AppIcons.filter,
                onTap: _pickState,
              ),
            ),
            Expanded(
              child: FilterButton(
                section.linkLabel(shop),
                icon: section.linkIcon,
                to: section.linkTo,
                highlighted: true,
              ),
            ),
          ],
        ),
        const Gap(12),
        _InvoicesSummary(
          icon: section.summaryIcon,
          title: filtered
              ? 'إجمالي النتائج'
              : section.summaryTitle(_period.label == datePeriods.first),
          total: money(
            filtered || whole == null
                ? entries.fold<num>(0, (sum, entry) => sum + entry.amount)
                : whole(shop, _period),
          ),
          count: '${entries.length}',
          unit: entries.length >= 3 && entries.length <= 10 ? few : one,
        ),
        const Gap(16),
        if (entries.isEmpty) ...[
          const Gap(40),
          const ResultIcon(
            AppIcons.search,
            tone: Tone.neutral,
            size: 88,
            square: true,
          ),
          const Gap(16),
          const BodyText('لا توجد نتائج مطابقة', center: true, line: 34),
          const Gap(8),
          AppButton.card('عرض الكل', height: 44, onTap: _showAll),
        ],
        for (final MapEntry(key: day, value: items) in days.entries) ...[
          _DayHeader(
            daysAgo(day) == 0 ? 'اليـوم' : day.relative,
            counted(items.length, one, few),
          ),
          const Gap(6),
          for (final entry in items)
            ActivityRow(
              entry.row,
              onTap: () {
                shop.open(entry.item);
                context.go(entry.row.to!);
              },
            ),
          const Gap(16),
        ],
      ],
    );
  }
}

class _DayHeader extends StatelessWidget {
  const _DayHeader(this.day, this.count);

  final String day;
  final String count;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Row(
      children: [
        Expanded(
          child: Text(
            day,
            style: AppText.bold(16, line: 32, color: colors.textPrimary),
          ),
        ),
        Text(
          count,
          style: AppText.regular(12, line: 32, color: colors.textHint),
        ),
      ],
    );
  }
}

class _InvoicesSummary extends StatelessWidget {
  const _InvoicesSummary({
    required this.icon,
    required this.title,
    required this.total,
    required this.count,
    required this.unit,
  });

  final AppIcons icon;
  final String title;
  final String total;
  final String count;
  final String unit;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      constraints: const BoxConstraints(minHeight: 74),
      padding: const EdgeInsetsDirectional.only(start: 16, end: 8),
      decoration: BoxDecoration(
        color: colors.card,
        borderRadius: BorderRadius.circular(18),
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            IconTile(
              icon,
              size: 46,
              iconSize: 22,
              radius: 14,
              color: colors.softTile,
            ),
            const SizedBox(width: 11),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppText.regular(
                      12,
                      line: 23,
                      color: colors.textHint,
                    ),
                  ),
                  Text.rich(
                    TextSpan(
                      text: total,
                      style: AppText.bold(
                        24,
                        line: 33,
                        color: colors.summaryValue,
                      ),
                      children: [
                        TextSpan(
                          text: '  ل.س',
                          style: AppText.medium(
                            12,
                            line: 28,
                            color: colors.textHint,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            VerticalDivider(
              width: 1,
              indent: 18,
              endIndent: 18,
              color: colors.divider,
            ),
            const SizedBox(width: 7),
            SizedBox(
              width: 65,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    count,
                    style: AppText.bold(
                      23,
                      line: 33,
                      color: colors.textPrimary,
                    ),
                  ),
                  Text(
                    unit,
                    style: AppText.regular(
                      11,
                      line: 23,
                      color: colors.textHint,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
