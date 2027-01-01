/// 8400 as '8,400', with up to two decimals when they are needed.
String money(num amount) {
  final cents = (amount * 100).round();
  final whole = '${cents.abs() ~/ 100}'.replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+$)'),
    (_) => ',',
  );
  var rest = '${cents.abs() % 100}'.padLeft(2, '0');
  if (rest.endsWith('0') && rest != '00') rest = rest[0];
  return '${cents < 0 ? '-' : ''}$whole${rest == '00' ? '' : '.$rest'}';
}

/// 8400 as '8,400 ل.س'.
String pounds(num amount) => '${money(amount)} ل.س';

/// 20 as '$20'.
String dollars(num amount) => '\$${money(amount)}';

/// A rate always shows two decimals, such as '152.50'.
String rateText(num rate) => rate.toStringAsFixed(2);

/// Arabic digits and separators as the ones used in the app.
String _latin(String text) => text
    .replaceAllMapped(RegExp('[٠-٩]'), (m) => '${m[0]!.codeUnitAt(0) - 0x660}')
    .replaceAll('٫', '.')
    .replaceAll(RegExp('[,٬]'), '');

/// Number written in [text], such as 1200 in '1,200 ل.س'. Zero if none.
num amountIn(String text) {
  final found = RegExp(r'\d+(\.\d+)?|\.\d+').firstMatch(_latin(text))?[0];
  final number = num.tryParse(found ?? '') ?? 0;
  return number == number.roundToDouble() ? number.round() : number;
}

/// [amount] with its sign, kept left to right inside Arabic text.
String signed(num amount, {bool plus = true, String Function(num)? as}) {
  final sign = amount < 0
      ? '−'
      : amount > 0 && plus
      ? '+'
      : '';
  if (sign.isEmpty) return (as ?? money)(amount);
  // Only the number keeps its sign on the left, the currency follows it.
  final text = (as ?? money)(amount.abs());
  final end = text.indexOf(' ');
  final number = end < 0 ? text : text.substring(0, end);
  return '\u2066$sign$number\u2069${text.substring(number.length)}';
}

/// Spelling that searches compare, so «الاغذيه» finds «الأغذية».
String searchable(String text) =>
    _latin(text)
        .toLowerCase()
        .replaceAll(RegExp('[أإآٱ]'), 'ا')
        .replaceAll('ة', 'ه')
        .replaceAll('ى', 'ي')
        .replaceAll(RegExp('[\u0640\u064B-\u0652#]'), '')
        .trim();

/// Whether one of [fields] contains [query]. An empty query finds everything.
bool found(String query, Iterable<String?> fields) {
  final text = searchable(query);
  return text.isEmpty ||
      fields.any((field) => field != null && searchable(field).contains(text));
}

/// [count] with the noun that suits it: 1 قطعة, 3 قطع, 20 قطعة.
String counted(num count, String one, String few) =>
    '${money(count)} ${count >= 3 && count <= 10 ? few : one}';

/// A quantity with its unit, in the form that suits the number.
String amountOf(num quantity, [String unit = 'قطعة']) => unit == 'قطعة'
    ? '${signed(quantity, plus: false)} '
          '${quantity >= 3 && quantity <= 10 ? 'قطع' : unit}'
    : '${signed(quantity, plus: false)} $unit';
