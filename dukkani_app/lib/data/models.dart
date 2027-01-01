import '../core/dates.dart';
import '../core/format.dart';
import '../core/theme/app_colors.dart';

export '../core/dates.dart';
export '../core/format.dart';

/// Where a product is kept.
enum ProductState { active, archived, trashed }

class Product {
  const Product({
    required this.id,
    required this.name,
    required this.categoryId,
    required this.price,
    required this.cost,
    this.stock = 0,
    this.minimum = 5,
    this.barcode = '',
    this.unit = 'قطعة',
    this.hasPhoto = false,
    this.priceUsd,
    this.tracksBatches = false,
    this.batches = const [],
    this.packs = const [],
    this.state = ProductState.active,
    this.movedAt,
  });

  final String id;
  final String name;
  final String categoryId;

  /// In pounds.
  final num price;
  final num cost;
  final num stock;
  final num minimum;
  final String barcode;
  final String unit;
  final bool hasPhoto;

  /// Set when the price follows the dollar.
  final num? priceUsd;
  final bool tracksBatches;
  final List<Batch> batches;
  final List<Pack> packs;
  final ProductState state;

  /// When it was archived or moved to the trash.
  final DateTime? movedAt;

  bool get isActive => state == ProductState.active;
  num get profit => price - cost;
  bool get isOut => stock <= 0;
  bool get isLow => stock <= minimum;

  /// Colour of the stock count.
  Tone get tone => isOut
      ? Tone.critical
      : isLow
      ? Tone.caution
      : Tone.neutral;

  Product copyWith({
    String? name,
    String? categoryId,
    num? price,
    num? cost,
    num? stock,
    num? minimum,
    String? barcode,
    String? unit,
    bool? hasPhoto,
    num? Function()? priceUsd,
    bool? tracksBatches,
    List<Batch>? batches,
    List<Pack>? packs,
    ProductState? state,
    DateTime? movedAt,
  }) => Product(
    id: id,
    name: name ?? this.name,
    categoryId: categoryId ?? this.categoryId,
    price: price ?? this.price,
    cost: cost ?? this.cost,
    stock: stock ?? this.stock,
    minimum: minimum ?? this.minimum,
    barcode: barcode ?? this.barcode,
    unit: unit ?? this.unit,
    hasPhoto: hasPhoto ?? this.hasPhoto,
    priceUsd: priceUsd == null ? this.priceUsd : priceUsd(),
    tracksBatches: tracksBatches ?? this.tracksBatches,
    batches: batches ?? this.batches,
    packs: packs ?? this.packs,
    state: state ?? this.state,
    movedAt: movedAt ?? this.movedAt,
  );
}

class Batch {
  const Batch(
    this.name,
    this.quantity, {
    this.expiry,
    this.received,
    this.source = '',
  });

  final String name;
  final num quantity;
  final DateTime? expiry;
  final DateTime? received;
  final String source;

  bool get isExpired => expiry != null && dayOf(expiry!).isBefore(dayOf(now()));
}

/// A way a product is sold together, such as a carton of 24.
class Pack {
  const Pack(this.name, this.units, this.price, {this.barcode = ''});

  final String name;
  final num units;
  final num price;
  final String barcode;
}

class StockMove {
  const StockMove({
    required this.productId,
    required this.title,
    required this.quantity,
    required this.before,
    required this.time,
    this.cost,
    this.note,
    this.damaged = false,
  });

  final String productId;
  final String title;

  /// Negative when the stock went down.
  final num quantity;
  final num before;
  final DateTime time;
  final num? cost;
  final String? note;
  final bool damaged;

  num get after => before + quantity;
}

class PriceChange {
  const PriceChange(this.productId, this.title, this.from, this.to, this.time);

  final String productId;
  final String title;
  final num from;
  final num to;
  final DateTime time;
}

/// One product of an invoice or a return.
class Line {
  const Line(
    this.productId,
    this.name,
    this.quantity,
    this.price, {
    this.unit = 'قطعة',
    this.damaged = false,
  });

  final String productId;
  final String name;
  final num quantity;

  /// Price of one unit, or its cost in a purchase.
  final num price;
  final String unit;
  final bool damaged;

  num get total => quantity * price;

  Line copyWith({num? quantity, num? price, bool? damaged}) => Line(
    productId,
    name,
    quantity ?? this.quantity,
    price ?? this.price,
    unit: unit,
    damaged: damaged ?? this.damaged,
  );
}

extension LineSums on Iterable<Line> {
  num get total => fold(0, (sum, line) => sum + line.total);
  num get pieces => fold(0, (sum, line) => sum + line.quantity);
}

// The accounts have the names of the functions that write money.
const _usd = dollars;
const _syp = pounds;

/// Where money is kept.
enum Account {
  pounds('نقد الليرة السورية', 'نقد الليرة', 'نقداً — ليرة'),
  dollars('نقد الدولار', 'نقد الدولار', 'نقداً — دولار'),
  sham('شام كاش', 'شام كاش', 'شام كاش');

  const Account(this.label, this.shortLabel, this.method);

  final String label;
  final String shortLabel;

  /// Name when something is paid with it.
  final String method;

  /// [amount] in the currency of the account.
  String text(num amount) => (this == dollars ? _usd : _syp)(amount);

  /// From the choices of a payment form.
  static Account of(String? method, String? currency) =>
      method != null && method.contains('شام')
      ? sham
      : currency != null && currency.contains('دولار')
      ? dollars
      : pounds;
}

/// Money paid from or to an account, in the currency of the account.
typedef Paid = ({Account account, num amount});

enum PayStatus { paid, partial, debt }

class Sale {
  const Sale({
    required this.number,
    required this.time,
    required this.lines,
    required this.paid,
    this.customer,
    this.discount = 0,
    this.tip = 0,
    this.method = 'نقداً — ليرة',
    this.cancelled = false,
  });

  final int number;
  final DateTime time;
  final List<Line> lines;

  /// Name of the debtor, or null for a direct sale.
  final String? customer;
  final num discount;

  /// In pounds, without the tip.
  final num paid;
  final num tip;
  final String method;
  final bool cancelled;

  String get title => customer ?? 'بيع مباشر';
  num get subtotal => lines.total;
  num get total => subtotal - discount;
  num get debt => total - paid;
  PayStatus get status => debt <= 0
      ? PayStatus.paid
      : paid > 0
      ? PayStatus.partial
      : PayStatus.debt;

  Sale copyWith({
    List<Line>? lines,
    num? paid,
    num? discount,
    bool? cancelled,
  }) => Sale(
    number: number,
    time: time,
    lines: lines ?? this.lines,
    customer: customer,
    discount: discount ?? this.discount,
    paid: paid ?? this.paid,
    tip: tip,
    method: method,
    cancelled: cancelled ?? this.cancelled,
  );
}

/// An invoice put aside to be finished later.
class HeldSale {
  const HeldSale(this.time, this.lines, this.discount);

  final DateTime time;
  final List<Line> lines;
  final num discount;
}

class PurchasePayment {
  const PurchasePayment(this.amount, this.time, this.method);

  /// In pounds.
  final num amount;
  final DateTime time;
  final String method;
}

class Purchase {
  const Purchase({
    required this.number,
    required this.time,
    required this.title,
    required this.lines,
    this.payments = const [],
    this.returned = 0,
    this.cancelled = false,
  });

  final int number;
  final DateTime time;
  final String title;
  final List<Line> lines;
  final List<PurchasePayment> payments;

  /// What returns took off the amount due.
  final num returned;
  final bool cancelled;

  num get total => lines.total;
  num get paid => payments.fold(0, (sum, item) => sum + item.amount);
  num get due {
    final rest = total - returned - paid;
    return rest < 0 ? 0 : rest;
  }

  PayStatus get status => due <= 0
      ? PayStatus.paid
      : paid > 0
      ? PayStatus.partial
      : PayStatus.debt;

  Purchase copyWith({
    List<Line>? lines,
    List<PurchasePayment>? payments,
    num? returned,
    bool? cancelled,
  }) => Purchase(
    number: number,
    time: time,
    title: title,
    lines: lines ?? this.lines,
    payments: payments ?? this.payments,
    returned: returned ?? this.returned,
    cancelled: cancelled ?? this.cancelled,
  );
}

enum ReturnKind {
  sale('مرتجع بيع', Tone.neutral),
  purchase('مرتجع شراء', Tone.neutral),
  exchange('استبدال', Tone.positive),
  standalone('مرتجع مستقل', Tone.caution);

  const ReturnKind(this.label, this.tone);

  final String label;
  final Tone tone;
}

class GoodsReturn {
  const GoodsReturn({
    required this.number,
    required this.kind,
    required this.time,
    required this.title,
    required this.lines,
    this.source,
    this.method = 'نقداً — ليرة',
    this.refund,
    this.reason,
    this.replacement,
    this.cancelled = false,
  });

  final int number;
  final ReturnKind kind;
  final DateTime time;
  final String title;
  final List<Line> lines;

  /// Number of the invoice, if there is one.
  final int? source;
  final String method;

  /// Money given back or received. The whole value when null.
  final num? refund;
  final String? reason;

  /// What the customer took instead, for an exchange.
  final Line? replacement;
  final bool cancelled;

  num get total => lines.total;

  /// The part that lowered a debt instead of being paid back.
  num get credit => kind == ReturnKind.exchange ? 0 : total - (refund ?? total);
  bool get ofSale => kind != ReturnKind.purchase;

  /// فاتورة #1042, or the lack of one.
  String get sourceLabel => switch (kind) {
    ReturnKind.purchase => 'شراء #$source',
    ReturnKind.standalone => 'دون فاتورة',
    _ => 'بيع #$source',
  };

  GoodsReturn copyWith({List<Line>? lines, num? refund, bool? cancelled}) =>
      GoodsReturn(
        number: number,
        kind: kind,
        time: time,
        title: title,
        lines: lines ?? this.lines,
        source: source,
        method: method,
        refund: refund ?? this.refund,
        reason: reason,
        replacement: replacement,
        cancelled: cancelled ?? this.cancelled,
      );
}

enum CashKind {
  sale,
  purchase,
  debt,
  refund,
  expense,
  deposit,
  withdraw,
  count,
  conversion,
  correction,
}

class CashMove {
  const CashMove({
    required this.number,
    required this.kind,
    required this.title,
    required this.account,
    required this.amount,
    required this.before,
    required this.time,
    this.note = '',
    this.reference = '',
    this.cancelled = false,
    this.correctedTo,
  });

  final int number;
  final CashKind kind;
  final String title;
  final Account account;

  /// In the currency of the account. Negative when money goes out.
  final num amount;
  final num before;
  final DateTime time;
  final String note;

  /// Number of the invoice behind it.
  final String reference;
  final bool cancelled;
  final num? correctedTo;

  String get id => '#C-${'$number'.padLeft(3, '0')}';
  bool get isManual => kind == CashKind.deposit || kind == CashKind.withdraw;

  CashMove copyWith({bool? cancelled, num? correctedTo}) => CashMove(
    number: number,
    kind: kind,
    title: title,
    account: account,
    amount: amount,
    before: before,
    time: time,
    note: note,
    reference: reference,
    cancelled: cancelled ?? this.cancelled,
    correctedTo: correctedTo ?? this.correctedTo,
  );
}

class Conversion {
  const Conversion({
    required this.toPounds,
    required this.usd,
    required this.rate,
    required this.time,
  });

  final bool toPounds;
  final num usd;
  final num rate;
  final DateTime time;

  num get syp => usd * rate;
}

class Expense {
  const Expense({
    required this.number,
    required this.personal,
    required this.name,
    required this.category,
    required this.amount,
    required this.time,
    this.account = Account.pounds,
    this.ownMoney = false,
    this.cancelled = false,
    this.note = '',
  });

  final int number;
  final bool personal;
  final String name;
  final String category;

  /// In pounds.
  final num amount;
  final DateTime time;
  final Account account;

  /// Paid by the owner, not by the shop.
  final bool ownMoney;
  final bool cancelled;
  final String note;

  String get id => '#E-${'$number'.padLeft(3, '0')}';
  String get method => switch (account) {
    Account.sham => 'شام كاش',
    Account.dollars => 'نقد دولار',
    Account.pounds => 'نقد',
  };
  String get source => ownMoney ? 'مال شخصي' : 'مال المحل';

  Expense copyWith({
    String? name,
    String? category,
    num? amount,
    DateTime? time,
    bool? cancelled,
    Account? account,
    bool? ownMoney,
    String? note,
  }) => Expense(
    number: number,
    personal: personal,
    name: name ?? this.name,
    category: category ?? this.category,
    amount: amount ?? this.amount,
    time: time ?? this.time,
    account: account ?? this.account,
    ownMoney: ownMoney ?? this.ownMoney,
    note: note ?? this.note,
    cancelled: cancelled ?? this.cancelled,
  );
}

/// Expected and actual money, by [Account].
class CashCount {
  const CashCount({
    required this.number,
    required this.time,
    required this.expected,
    required this.actual,
    required this.rate,
  });

  final int number;
  final DateTime time;
  final List<num> expected;
  final List<num> actual;
  final num rate;

  String get id => '#A-${'$number'.padLeft(3, '0')}';
  num difference(Account account) =>
      actual[account.index] - expected[account.index];
  bool get matches => Account.values.every((a) => difference(a) == 0);

  static num worth(List<num> amounts, num rate) =>
      amounts[0] + amounts[1] * rate + amounts[2];
  num get net => worth(actual, rate) - worth(expected, rate);

  CashCount withActual(Account account, num amount) => CashCount(
    number: number,
    time: time,
    expected: expected,
    actual: [
      for (final item in Account.values)
        item == account ? amount : actual[item.index],
    ],
    rate: rate,
  );
}

/// What the shelf holds against what the app says.
class CountLine {
  const CountLine(this.productId, this.name, this.recorded, [this.counted]);

  final String productId;
  final String name;
  final num recorded;

  /// Null until it is counted.
  final num? counted;

  num get difference => (counted ?? recorded) - recorded;
}

class ProductCount {
  const ProductCount({
    required this.number,
    required this.title,
    required this.time,
    required this.lines,
    this.approved = true,
  });

  final int number;
  final String title;
  final DateTime time;
  final List<CountLine> lines;
  final bool approved;

  String get id => '#I-${'$number'.padLeft(3, '0')}';
  Iterable<CountLine> get done => lines.where((l) => l.counted != null);

  ProductCount copyWith({List<CountLine>? lines, bool? approved}) =>
      ProductCount(
        number: number,
        title: title,
        time: time,
        lines: lines ?? this.lines,
        approved: approved ?? this.approved,
      );
}

class Backup {
  const Backup({
    required this.time,
    required this.megabytes,
    this.automatic = false,
    this.failed = false,
    this.memory,
  });

  final DateTime time;
  final num megabytes;
  final bool automatic;
  final bool failed;

  /// Everything the app held then. Null for the copies that came with the
  /// sample content, which bring that content back.
  final Object? memory;

  String get fileName =>
      'Dukkani-${'${time.month}'.padLeft(2, '0')}'
      '${'${time.day}'.padLeft(2, '0')}';
  String get size => '$megabytes MB';
  String get label => '${time.named} · ${time.clock24}';
  String get kind => automatic ? 'تلقائي' : 'يدوي';
}

/// Pounds for one dollar.
class Rate {
  const Rate(this.value, this.updatedAt, {this.manual = false});

  final num value;
  final DateTime updatedAt;
  final bool manual;

  String get source => manual ? 'يدوي' : 'Liraty';
}
