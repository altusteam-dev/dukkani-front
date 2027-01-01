import 'package:material_ui/material_ui.dart';

import '../core/widgets/kit.dart';
import 'shop.dart';

/// The amount, method and currency of a payment. The amount follows the
/// currency: 1,525 pounds become $10 when dollars are picked.
mixin PaymentInputs<T extends StatefulWidget> on Inputs<T> {
  Account _shown = Account.pounds;

  Account get account => Account.of(
    has('method') ? text('method') : FieldOptions.methods.first,
    text('currency'),
  );
  bool get inDollars => account == Account.dollars;

  /// The written amount in pounds.
  num get amount =>
      inDollars ? number('amount') * shop.rate.value.value : number('amount');

  /// What to hand over, for [Shop] methods that move money.
  Paid get paid => (account: account, amount: number('amount'));

  /// Writes [pounds] in the currency that is picked.
  void setAmount(num pounds) => input('amount').text = money(
    inDollars ? (pounds / shop.rate.value.value * 100).round() / 100 : pounds,
  );

  void _convert() {
    final pounds = _shown == Account.dollars
        ? number('amount') * shop.rate.value.value
        : number('amount');
    setAmount(pounds);
    setState(() => _shown = account);
  }

  Widget paymentPickers({String verb = 'الدفع', bool bordered = true}) =>
      Halves(
        AppField.picker(
          bordered: bordered,
          label: 'وسيلة $verb',
          options: FieldOptions.methods,
          controller: input('method', FieldOptions.methods.first),
          onPicked: (_) => _convert(),
          height: 48,
          dense: true,
        ),
        AppField.picker(
          bordered: bordered,
          label: 'عملة $verb',
          options: FieldOptions.currencies,
          controller: input('currency', FieldOptions.currencies.first),
          onPicked: (_) => _convert(),
          height: 48,
          dense: true,
        ),
        gap: 12,
      );

  /// [amount] as it is paid: in pounds, and in dollars too when they are used.
  String amountLabel(num pounds_) => inDollars
      ? '${dollars(pounds_ / shop.rate.value.value)} · ${pounds(pounds_)}'
      : pounds(pounds_);
}
