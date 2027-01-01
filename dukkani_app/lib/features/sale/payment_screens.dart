import 'package:flutter/widgets.dart';

import '../../core/remembered.dart';
import '../../core/widgets/kit.dart';
import '../../data/shop.dart';

const _checkoutPath = '/sale/checkout';

/// 90.44 | إتمام البيع
///
/// Every way to settle an invoice, on one screen: in cash, in dollars (90.45),
/// through Sham Cash (90.46), two ways at once (90.47), as a debt (90.48) or
/// in part (90.49). Each choice changes the details under it.
class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({
    super.key,
    this.type = SaleType.paid,
    this.shamCash = false,
    this.dollars = false,
    this.split = false,
  });

  /// What is chosen at first.
  final SaleType type;
  final bool shamCash;
  final bool dollars;
  final bool split;

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> with Inputs {
  late SaleType _type = widget.type;
  late bool _shamCash = widget.shamCash || !recall('sale.cash', true);
  late bool _dollars = widget.dollars;
  late bool _split = widget.split;
  bool _arrived = true;
  late String? _debtorId = shop.draft.value.debtorId;

  num get _due => shop.draft.value.total;
  num get _tip => shop.draft.value.tip;
  num get _rate => has('rate') ? number('rate') : shop.rate.value.value;
  num get _dueInDollars => (_due / _rate * 100).ceil() / 100;
  DebtorData? get _debtor =>
      shop.debtors.value.where((d) => d.id == _debtorId).firstOrNull;

  /// Dollars are taken in cash only.
  bool get _inDollars => _dollars && !_shamCash;
  Account get _account => _shamCash
      ? Account.sham
      : _dollars
      ? Account.dollars
      : Account.pounds;

  /// What stays for the customer, in the currency that was paid.
  num get _change => _inDollars
      ? number('receivedUsd') - _dueInDollars - _tip / _rate
      : number('received') - _due - _tip;

  /// One of the two ways to pay at once, with its amount in pounds.
  (Account, num) _way(int index) {
    final method = text('way$index');
    final account = Account.of(method, method);
    final amount = number('amount$index');
    return (account, account == Account.dollars ? amount * _rate : amount);
  }

  num get _splitTotal => _way(1).$2 + _way(2).$2;
  num get _partPaid => _inDollars ? number('partUsd') * _rate : number('part');

  bool get _ready => switch (_type) {
    SaleType.paid when _split => (_splitTotal - _due).abs() < .01,
    SaleType.paid when _shamCash => _arrived && number('transfer') >= _due,
    SaleType.paid => _change >= -.001,
    SaleType.partial => _debtor != null && _partPaid > 0 && _partPaid < _due,
    SaleType.debt => _debtor != null,
  };

  void _approve() {
    final draft = shop.draft.value;
    final cash = _type == SaleType.paid && !_split && !_shamCash;
    if (cash && _change > shop.balance(_account)) {
      return context.go('/sale/no-change', arguments: (_change, _account));
    }
    num into(Account account, num pounds) =>
        account == Account.dollars ? pounds / _rate : pounds;
    final (paid, parts) = switch (_type) {
      SaleType.paid when _split => (_due, [_way(1), _way(2)]),
      SaleType.paid => (_due, [(_account, _due + (cash ? _tip : 0))]),
      SaleType.partial => (_partPaid, [(_account, _partPaid)]),
      SaleType.debt => (0, const <(Account, num)>[]),
    };
    shop
      ..addSale(
        Sale(
          number: shop.nextSale,
          time: now(),
          lines: draft.lines,
          customer: _type == SaleType.paid ? null : _debtor!.name,
          discount: draft.discountValue,
          paid: paid,
          tip: cash ? _tip : 0,
          method: switch (_type) {
            SaleType.debt => 'دين',
            SaleType.paid when _split =>
              '${_way(1).$1.method} + ${_way(2).$1.method}',
            _ => _account.method,
          },
        ),
        received: [
          for (final (account, amount) in parts)
            (account: account, amount: into(account, amount)),
        ],
      )
      ..startDraft();
    context.go(switch (_type) {
      SaleType.debt => '/sale/success/debt',
      SaleType.partial => '/sale/success/partial',
      SaleType.paid when _inDollars && !_split => '/sale/success/dollar',
      SaleType.paid => '/sale/success',
    });
  }

  Future<void> _pickDebtor() async {
    final picked = await Navigator.of(context)
        .pushNamed<Object?>('/sale/debtor');
    if (picked is! DebtorData || !mounted) return;
    setState(() => _debtorId = picked.id);
    shop.draft.value = shop.draft.value.copyWith(debtorId: picked.id);
  }

  @override
  Widget build(BuildContext context) {
    context.shop;
    // The choices switched off in the sale settings are left out.
    final types = [
      SaleType.paid,
      if (recall('sale.partial', true)) SaleType.partial,
      if (recall('sale.debt', true)) SaleType.debt,
    ];
    return AppPage(
      title: 'إتمام البيع',
      action: AppButton('اعتماد الفاتورة', enabled: _ready, onTap: _approve),
      children: [
        SummaryCard(SummaryData('صافي المستحق', pounds(_due), 'فاتورة جديدة')),
        const Gap(12),
        if (types.length > 1) ...[
          const FieldLabel('نوع البيع', line: 28),
          const Gap(6),
          ChoiceGroup(
            [
              for (final type in types)
                Choice(switch (type) {
                  SaleType.paid => 'مدفوع',
                  SaleType.partial => 'جزئي',
                  SaleType.debt => 'دين',
                }),
            ],
            columns: types.length,
            gap: 8,
            selected: types.indexOf(_type),
            onChanged: (index) => setState(() => _type = types[index]),
          ),
          const Gap(12),
        ],
        InPlace(
          value: (_type, _split),
          child: switch (_type) {
            SaleType.paid when _split => _twoWays(),
            SaleType.paid => _paid(),
            SaleType.partial => _partial(),
            SaleType.debt => _debt(),
          },
        ),
      ],
    );
  }

  Widget _method() => Stacked([
    const FieldLabel('وسيلة القبض', line: 28),
    const Gap(6),
    ChoiceGroup(
      const [Choice('نقداً'), Choice('شام كاش')],
      selected: _shamCash ? 1 : 0,
      gap: 8,
      onChanged: (index) => setState(() => _shamCash = index == 1),
    ),
    const Gap(12),
  ]);

  bool get _takesDollars => recall('sale.dollars', true);

  Widget _currency() => AppField.picker(
    label: 'عملة القبض',
    options: FieldOptions.currencies,
    value: FieldOptions.currencies[_dollars ? 1 : 0],
    onPicked: (currency) =>
        setState(() => _dollars = currency == FieldOptions.currencies[1]),
  );

  Widget _paid() => Stacked([
    if (recall('sale.cash', true) && recall('sale.sham', true)) _method(),
    InPlace(value: _shamCash, child: _shamCash ? _transfer() : _cash()),
    const Gap(12),
    AppButton.card(
      'إضافة وسيلة قبض ثانية',
      onTap: () => setState(() => _split = true),
    ),
  ]);

  Widget _cash() => Stacked([
    if (_takesDollars) ...[_currency(), const Gap(12)],
    InPlace(value: _dollars, child: _dollars ? _dollarCash() : _liraCash()),
    if (recall('sale.tip', true)) ...[
      const Gap(10),
      AppButton.card(
        _tip > 0 ? 'الإكرامية: ${pounds(_tip)}' : 'إكرامية اختيارية',
        onTap: () => context.go(
          '/sale/tip',
          arguments: _inDollars
              ? number('receivedUsd') * _rate
              : number('received'),
        ),
      ),
    ],
  ]);

  Widget _rest(String label, String Function(num) as) {
    final short = _change < -.001;
    return ListRow(
      RowData(
        short ? 'المبلغ الناقص' : label,
        value: as(short ? -_change : _change.abs()),
        tone: short ? Tone.critical : Tone.positive,
      ),
      height: 54,
    );
  }

  Widget _liraCash() => Stacked([
    AppField(
      label: 'المبلغ المستلم',
      controller: input('received', _due),
      number: true,
    ),
    const Gap(12),
    _rest('الباقي للزبون', pounds),
  ]);

  Widget _dollarCash() => Stacked([
    AppField(
      label: 'سعر الصرف',
      controller: input('rate', rateText(shop.rate.value.value)),
      number: true,
    ),
    const Gap(12),
    ListRow(
      RowData('المستحق بالدولار', value: dollars(_dueInDollars)),
      height: 54,
    ),
    const Gap(10),
    AppField(
      label: 'المبلغ المستلم بالدولار',
      controller: input('receivedUsd', _dueInDollars.ceil()),
      number: true,
    ),
    const Gap(12),
    _rest('الباقي بالدولار', dollars),
    const Gap(10),
    const InfoNote('يعاد الباقي بنفس العملة المدفوعة.', minHeight: 60),
  ]);

  Widget _transfer() => Stacked([
    AppField(
      label: 'المبلغ المحول',
      controller: input('transfer', _due),
      number: true,
    ),
    const Gap(12),
    const FieldLabel('وصول الحوالة', line: 28),
    const Gap(6),
    ChoiceGroup(
      const [Choice('لم يصل'), Choice('تم التأكد')],
      selected: _arrived ? 1 : 0,
      gap: 8,
      onChanged: (index) => setState(() => _arrived = index == 1),
    ),
    const Gap(12),
    const InfoNote(
      'تأكيد استلام الحوالة مسؤولية صاحب المحل؛ لا يوجد تكامل دفع مباشر.',
      minHeight: 66,
    ),
  ]);

  List<Widget> _wayFields(int index, String title, String method) => [
    SectionTitle(title, line: 34),
    const Gap(6),
    AppField.picker(
      label: 'الوسيلة',
      options: FieldOptions.methodsWithCurrency,
      controller: input('way$index', method),
    ),
    const Gap(12),
    AppField(
      label: _way(index).$1 == Account.dollars ? 'المبلغ بالدولار' : 'المبلغ',
      controller: input('amount$index', index == 1 ? _due : 0),
      number: true,
      // The second way takes what the first one leaves.
      onChanged: index == 1
          ? (_) {
              final rest = _due - _way(1).$2;
              input('amount2').text = money(
                rest <= 0
                    ? 0
                    : _way(2).$1 == Account.dollars
                    ? rest / _rate
                    : rest,
              );
            }
          : null,
    ),
    const Gap(12),
  ];

  Widget _twoWays() {
    final first = _wayFields(1, 'وسيلة القبض الأولى', 'نقداً — ليرة');
    final second = _wayFields(2, 'وسيلة القبض الثانية', 'شام كاش — ليرة');
    final rest = _due - _splitTotal;
    return Stacked([
      ...first,
      ...second,
      RowList(height: 54, gap: 10, [
        RowData('إجمالي القبض', value: pounds(_splitTotal)),
        RowData(
          'المتبقي',
          value: signed(rest, plus: false, as: pounds),
          tone: rest.abs() < .01 ? Tone.positive : Tone.critical,
        ),
      ]),
      const Gap(10),
      AppButton.card(
        'إزالة وسيلة القبض الثانية',
        onTap: () => setState(() => _split = false),
      ),
    ]);
  }

  Widget _debt() {
    final debtor = _debtor;
    return Stacked([
      const SectionTitle('المدين', line: 34),
      const Gap(6),
      if (debtor != null) ...[
        ListRow(
          RowData(
            debtor.name,
            subtitle: 'الرصيد السابق',
            value: pounds(debtor.balance),
          ),
          height: 72,
        ),
        const Gap(10),
      ],
      AppButton.card(
        debtor == null ? 'اختيار المدين' : 'تغيير المدين',
        onTap: _pickDebtor,
      ),
      const Gap(12),
      ListRow(RowData('الدين الجديد', value: pounds(_due)), height: 54),
      const Gap(10),
      SummaryCard(
        SummaryData(
          'رصيد المدين بعد البيع',
          pounds((debtor?.balance ?? 0) + _due),
          '',
        ),
      ),
    ]);
  }

  Widget _partial() {
    final debtor = _debtor;
    final debt = _due - _partPaid;
    return Stacked([
      ListRow(
        RowData(
          debtor?.name ?? 'اختيار المدين',
          subtitle: debtor == null ? null : 'اختيار المدين',
          to: '/sale/debtor',
        ),
        height: 72,
        onTap: _pickDebtor,
      ),
      const Gap(10),
      _method(),
      InPlace(
        value: _shamCash,
        child: _shamCash || !_takesDollars
            ? null
            : Stacked([_currency(), const Gap(12)]),
      ),
      AppField(
        key: ValueKey(_inDollars),
        label: _inDollars ? 'المبلغ المدفوع بالدولار' : 'المبلغ المدفوع',
        hint: 'أدخل القيمة',
        controller: input(_inDollars ? 'partUsd' : 'part'),
        number: true,
      ),
      const Gap(12),
      RowList(height: 54, gap: 10, [
        RowData(
          'الدين الناتج',
          value: signed(debt, plus: false, as: pounds),
          tone: Tone.critical,
        ),
        RowData(
          'رصيد المدين بعد البيع',
          value: pounds((debtor?.balance ?? 0) + debt),
        ),
      ]),
    ]);
  }
}

/// 90.51 | إكرامية اختيارية
class TipScreen extends StatefulWidget {
  const TipScreen({super.key});

  @override
  State<TipScreen> createState() => _TipScreenState();
}

class _TipScreenState extends State<TipScreen> with Inputs {
  @override
  Widget build(BuildContext context) {
    final draft = context.shop.draft.value;
    final received = switch (ModalRoute.of(context)?.settings.arguments) {
      final num amount => amount,
      _ => draft.total,
    };
    final extra = received - draft.total;
    final tip = amountIn(input('tip', draft.tip > 0 ? draft.tip : null).text);
    final tooMuch = tip > extra;
    return AppPage(
      title: 'إكرامية اختيارية',
      action: AppButton(
        'تأكيد',
        enabled: tip == 0 || !tooMuch,
        onTap: () {
          shop.draft.value = draft.copyWith(tip: tip);
          context.go(_checkoutPath);
        },
      ),
      children: [
        RowList(height: 54, gap: 10, [
          RowData('المستلم', value: pounds(received)),
          RowData('المستحق', value: pounds(draft.total)),
          RowData('الزائد', value: pounds(extra < 0 ? 0 : extra)),
        ]),
        const Gap(10),
        AppField(
          label: 'الإكرامية',
          hint: '0',
          controller: input('tip'),
          number: true,
        ),
        const Gap(12),
        ListRow(
          RowData(
            'الباقي المعاد',
            value: pounds(tooMuch || extra < 0 ? 0 : extra - tip),
          ),
          height: 54,
        ),
        const Gap(10),
        InfoNote(
          tip > 0 && tooMuch
              ? 'الإكرامية أكبر من المبلغ الزائد. عدّل المبلغ المستلم أولاً.'
              : 'تسجل الإكرامية كدخل مستقل عن المبيعات.',
          tone: tip > 0 && tooMuch ? Tone.caution : Tone.neutral,
          minHeight: 60,
        ),
      ],
    );
  }
}

/// 90.52 | الباقي غير متوفر
class NoChangeScreen extends StatelessWidget {
  const NoChangeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final (change, account) = switch (ModalRoute.of(context)
        ?.settings
        .arguments) {
      (final num change, final Account account) => (change, account),
      _ => (8, Account.pounds),
    };
    final as = account == Account.dollars ? dollars : pounds;
    return AppPage(
      title: 'الباقي غير متوفر',
      action: const AppButton('تعديل الدفع', to: _checkoutPath),
      children: [
        SummaryCard(
          SummaryData(
            'الباقي المطلوب',
            as(change),
            'النقد المتوفر للباقي: ${as(context.shop.balance(account))}',
          ),
          tone: Tone.caution,
        ),
        const Gap(12),
        const InfoNote(
          'لا يمكن اعتماد قبض غير متوازن. عدّل المبلغ المستلم أو طريقة القبض.',
          tone: Tone.caution,
          minHeight: 66,
        ),
      ],
    );
  }
}
