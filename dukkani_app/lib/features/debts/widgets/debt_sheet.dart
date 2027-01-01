import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// Argument for a [DebtSheet] opened outside a debtor's page: it asks for the
/// debtor first, then shows the form in the same place.
const askDebtor = 'ask-debtor';

/// What was written in a [DebtSheet].
class DebtAmount {
  const DebtAmount(
    this.pounds,
    this.given, {
    required this.dollars,
    required this.type,
  });

  final num pounds;

  /// As written, in the chosen currency.
  final num given;
  final bool dollars;

  /// Index of the chosen type.
  final int type;
}

/// Sheet that changes a debt: a new debt, a payment or a waiver.
class DebtSheet extends StatefulWidget {
  const DebtSheet({
    super.key,
    required this.title,
    required this.icon,
    required this.typeLabel,
    required this.types,
    required this.amountLabel,
    required this.resultLabel,
    required this.confirmLabel,
    required this.onConfirm,
    this.lowersDebt = true,
    this.afterTypes = const [],
    this.afterAmount = const [],
    this.beforeConfirm = const [],
    this.currencyPicker = false,
    this.dollars = false,
  });

  final String title;
  final AppIcons icon;
  final String typeLabel;
  final List<String> types;
  final String amountLabel;

  final String resultLabel;
  final String confirmLabel;

  /// Records it, before the sheet closes.
  final void Function(DebtorData debtor, DebtAmount amount) onConfirm;

  /// Payments and waivers: a green result, and the second type covers the
  /// whole balance.
  final bool lowersDebt;
  final List<Widget> afterTypes;
  final List<Widget> afterAmount;
  final List<Widget> beforeConfirm;

  /// The currency can be changed.
  final bool currencyPicker;

  /// Opens with the amount in dollars.
  final bool dollars;

  @override
  State<DebtSheet> createState() => _DebtSheetState();
}

class _DebtSheetState extends State<DebtSheet> {
  late final bool _asks =
      ModalRoute.of(context)?.settings.arguments == askDebtor;

  /// The list of debtors is on show instead of the form.
  late bool _picking = _asks;

  /// The amount is in dollars, which brings the exchange rate into the form.
  late bool _dollars = widget.dollars;
  int _type = 0;

  /// The chosen type covers the whole balance.
  bool get _whole => widget.lowersDebt && _type == 1;
  final _amount = TextEditingController();
  late final _rate = TextEditingController(
    text: rateText(shop.rate.value.value),
  );

  num get _balance => shop.debtor.balance;
  num get _rateValue => amountIn(_rate.text);

  /// The whole balance in the chosen currency, or nothing to start from.
  String get _suggested => !_whole
      ? ''
      : !_dollars
      ? money(_balance)
      : _rateValue == 0
      ? ''
      : money((_balance / _rateValue * 100).ceil() / 100);

  void _pickDebtor(DebtorData debtor) => setState(() {
    shop.open(debtor);
    // The form opens again on its first type.
    _type = 0;
    _amount.text = _suggested;
    _picking = false;
  });

  Future<void> _pickCurrency() async {
    final chosen = await showChoices(
      context,
      title: 'عملة القبض',
      options: FieldOptions.currencies,
      selected: FieldOptions.currencies[_dollars ? 1 : 0],
    );
    if (chosen == null || !mounted) return;
    final before = _equivalent;
    setState(() {
      _dollars = chosen == FieldOptions.currencies[1];
      _amount.text = _whole || before == 0
          ? _suggested
          : money(
              _dollars && _rateValue > 0
                  ? (before / _rateValue * 100).round() / 100
                  : before,
            );
    });
  }

  @override
  void dispose() {
    _amount.dispose();
    _rate.dispose();
    super.dispose();
  }

  void _pickType(int index) => setState(() {
    final whole = _whole;
    _type = index;
    if (whole != _whole) _amount.text = _suggested;
  });

  /// The amount in pounds. A few left over by rounding dollars do not count.
  num get _equivalent {
    final amount = amountIn(_amount.text) * (_dollars ? _rateValue : 1);
    return widget.lowersDebt && (amount - _balance).abs() < 2 && _dollars
        ? _balance
        : (amount * 100).round() / 100;
  }

  bool get _ready =>
      _equivalent > 0 && (!widget.lowersDebt || _equivalent <= _balance);

  String get _result {
    final amount = _equivalent;
    final left = widget.lowersDebt ? _balance - amount : _balance + amount;
    return pounds(left < 0 ? 0 : left);
  }

  void _confirm() {
    widget.onConfirm(
      shop.debtor,
      DebtAmount(
        _equivalent,
        amountIn(_amount.text),
        dollars: _dollars,
        type: _type,
      ),
    );
    context.back();
  }

  @override
  Widget build(BuildContext context) => AnimatedSize(
    duration: const Duration(milliseconds: 220),
    curve: Curves.easeOutCubic,
    alignment: Alignment.bottomCenter,
    child: _picking ? _debtors(context) : _form(context),
  );

  Widget _debtors(BuildContext context) => AppSheet(
    title: widget.title,
    titleIcon: widget.icon,
    titleSize: 23,
    bottomGap: 0,
    gap: 8,
    children: [_DebtorList(onPick: _pickDebtor)],
  );

  Widget _form(BuildContext context) => AppSheet(
    title: widget.title,
    titleIcon: widget.icon,
    titleSize: 23,
    bottomGap: 0,
    gap: 8,
    action: ListenableBuilder(
      listenable: Listenable.merge([_amount, _rate]),
      builder: (context, _) => AppButton(
        widget.confirmLabel,
        icon: AppIcons.check,
        height: 54,
        enabled: _ready,
        onTap: _confirm,
      ),
    ),
    children: [
      _CurrentDebtor(
        onChange: _asks ? () => setState(() => _picking = true) : null,
      ),
      const Gap(12),
      FieldLabel(widget.typeLabel, size: 13, line: 22),
      const Gap(2),
      SegmentedTabs(
        [for (final type in widget.types) Choice(type)],
        checked: true,
        selected: _type,
        onChanged: _pickType,
      ),
      ...widget.afterTypes,
      Gap(widget.afterTypes.isEmpty ? 14 : 2),
      FieldLabel(
        _dollars ? 'المبلغ المقبوض بالدولار' : widget.amountLabel,
        size: 13,
        line: 22,
      ),
      const Gap(4),
      _AmountField(
        _amount,
        dollars: _dollars,
        onCurrency: widget.currencyPicker ? _pickCurrency : null,
      ),
      InPlace(value: _dollars, child: _dollars ? _exchange() : null),
      ...widget.afterAmount,
      const Gap(12),
      ListenableBuilder(
        listenable: Listenable.merge([_amount, _rate]),
        builder: (context, _) =>
            _Result(widget.resultLabel, _result, lowersDebt: widget.lowersDebt),
      ),
      ...widget.beforeConfirm,
    ],
  );

  /// Rate and value in lira of a payment in dollars (07.08).
  Widget _exchange() => Padding(
    padding: const EdgeInsets.only(top: 10),
    child: Stacked([
      AppField(
        label: 'سعر الصرف الحالي',
        controller: _rate,
        number: true,
        height: 46,
        dense: true,
        bordered: true,
      ),
      const Gap(10),
      ListenableBuilder(
        listenable: Listenable.merge([_amount, _rate]),
        builder: (context, _) => ListRow(
          RowData('معادل التسديد', value: pounds(_equivalent)),
          height: 46,
        ),
      ),
    ]),
  );
}

/// Small line with an icon that explains the operation.
class DebtHint extends StatelessWidget {
  const DebtHint(this.text, {super.key, this.warning = false});

  final String text;
  final bool warning;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final color = warning ? colors.warning.text : colors.textHint;
    return Container(
      constraints: BoxConstraints(minHeight: warning ? 40 : 38),
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: warning
          ? BoxDecoration(
              color: colors.warning.background,
              borderRadius: BorderRadius.circular(10),
            )
          : null,
      child: Row(
        spacing: 10,
        children: [
          AppIcon(
            warning ? AppIcons.warning : AppIcons.info,
            size: 16,
            color: color,
          ),
          Expanded(
            child: Text(
              text,
              style: AppText.regular(11, line: 20, color: color),
            ),
          ),
        ],
      ),
    );
  }
}

/// Debtors to choose from, as in اختيار مدين (90.50).
class _DebtorList extends StatefulWidget {
  const _DebtorList({required this.onPick});

  final ValueChanged<DebtorData> onPick;

  @override
  State<_DebtorList> createState() => _DebtorListState();
}

class _DebtorListState extends State<_DebtorList> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final debtors = [
      for (final debtor in context.shop.activeDebtors)
        if (found(_query, [debtor.name, debtor.phone])) debtor,
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const FieldLabel('اختيار مدين', size: 13, line: 22),
        const Gap(6),
        SearchField(
          'ابحث عن اسم المدين',
          onChanged: (text) => setState(() => _query = text),
        ),
        const Gap(12),
        AppButton(
          'إضافة مدين جديد',
          height: 48,
          // Opens above this sheet, so saving comes back to it.
          onTap: () async {
            final debtor = await Navigator.of(context)
                .pushNamed<Object?>('/debts/add-debtor');
            if (debtor is DebtorData && mounted) widget.onPick(debtor);
          },
        ),
        const Gap(12),
        if (debtors.isEmpty)
          const BodyText('لا توجد نتائج مطابقة', center: true, line: 48),
        for (final debtor in debtors) ...[
          ListRow(
            RowData(debtor.name, value: pounds(debtor.balance)),
            height: 54,
            onTap: () => widget.onPick(debtor),
          ),
          const Gap(10),
        ],
      ],
    );
  }
}

class _CurrentDebtor extends StatelessWidget {
  const _CurrentDebtor({this.onChange});

  /// Goes back to the list of debtors.
  final VoidCallback? onChange;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final content = Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(8, 3, 10, 5),
      child: Row(
        children: [
          const IconTile(AppIcons.user, size: 36, iconSize: 18, radius: 11),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.shop.debtor.name,
                  style: AppText.bold(14, line: 25, color: colors.textPrimary),
                ),
                Text(
                  'الرصيد الحالي',
                  style: AppText.regular(11, line: 20, color: colors.textHint),
                ),
              ],
            ),
          ),
          Text(
            pounds(context.shop.debtor.balance),
            style: AppText.bold(15, line: 46, color: colors.textPrimary),
          ),
          if (onChange != null) ...[
            const SizedBox(width: 8),
            AppIcon(AppIcons.down, size: 14, color: colors.icon),
          ],
        ],
      ),
    );
    if (onChange != null) {
      return TapSurface(
        color: colors.card,
        radius: 14,
        onTap: onChange,
        child: content,
      );
    }
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.card,
        borderRadius: BorderRadius.circular(14),
      ),
      child: content,
    );
  }
}

class _AmountField extends StatelessWidget {
  const _AmountField(
    this.controller, {
    required this.dollars,
    required this.onCurrency,
  });

  final TextEditingController controller;
  final bool dollars;

  /// Changes the currency, where that is possible.
  final VoidCallback? onCurrency;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final currency = Container(
      height: 40,
      constraints: const BoxConstraints(minWidth: 54),
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: colors.page,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 12,
        children: [
          Text(
            dollars ? r'$' : 'ل.س',
            style: AppText.medium(14, line: 24, color: colors.textPrimary),
          ),
          if (onCurrency != null)
            AppIcon(AppIcons.down, size: 14, color: colors.icon),
        ],
      ),
    );
    return Material(
      color: colors.card,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        side: BorderSide(color: colors.fieldBorder),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Padding(
        padding: const EdgeInsetsDirectional.only(start: 16, end: 8),
        child: Row(
          spacing: 12,
          children: [
            Expanded(
              child: TextField(
                controller: controller,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                style: AppText.bold(27, line: 46, color: colors.textPrimary),
                cursorColor: colors.textPrimary,
                cursorHeight: AppText.cursor(27),
                decoration: InputDecoration.collapsed(
                  hintText: '0',
                  hintStyle: AppText.bold(27, line: 46, color: colors.textHint),
                ),
              ),
            ),
            if (onCurrency != null)
              GestureDetector(onTap: onCurrency, child: currency)
            else
              currency,
          ],
        ),
      ),
    );
  }
}

class _Result extends StatelessWidget {
  const _Result(this.label, this.value, {required this.lowersDebt});

  final String label;
  final String value;
  final bool lowersDebt;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      constraints: const BoxConstraints(minHeight: 60),
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: lowersDebt ? colors.success.background : colors.neutral,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Expanded(child: FieldLabel(label, size: 13)),
          Text(
            value,
            style: AppText.bold(
              22,
              line: 36,
              color: lowersDebt ? colors.success.text : colors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
