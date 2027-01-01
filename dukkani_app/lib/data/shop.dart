import 'package:flutter/widgets.dart';

import '../core/remembered.dart';
import '../features/debts/models/debtor_data.dart';
import '../features/inventory/data/count_settings.dart';
import '../features/notifications/data/unread_store.dart';
import '../features/products/data/category_store.dart';
import '../features/shop/data/shop_store.dart';
import '../features/shop/models/shop_data.dart';
import 'models.dart';
import 'sale_draft.dart';
import 'seed.dart';

export '../features/debts/models/debtor_data.dart';
export 'models.dart';
export 'sale_draft.dart';

/// Everything the screens show and change, kept in memory. It stands in for
/// the database and the business logic: a screen only reads these lists and
/// calls these methods, so they can later be filled from real data without
/// touching the screens. Closing the app brings the sample content back.
class Shop extends ChangeNotifier {
  Shop() {
    fillWithSamples(this);
    for (final store in _kept) {
      store.addListener(notifyListeners);
    }
    for (final store in _passing) {
      store.addListener(notifyListeners);
    }
    _samples = memory;
  }

  late Object _samples;

  // ---- What is kept ----

  final products = ValueNotifier<List<Product>>([]);
  final stockMoves = ValueNotifier<List<StockMove>>([]);
  final priceChanges = ValueNotifier<List<PriceChange>>([]);
  final sales = ValueNotifier<List<Sale>>([]);
  final held = ValueNotifier<List<HeldSale>>([]);
  final purchases = ValueNotifier<List<Purchase>>([]);
  final returns = ValueNotifier<List<GoodsReturn>>([]);
  final debtors = ValueNotifier<List<DebtorData>>([]);
  final cashMoves = ValueNotifier<List<CashMove>>([]);
  final opening = ValueNotifier<List<num>>([0, 0, 0]);
  final conversions = ValueNotifier<List<Conversion>>([]);
  final expenses = ValueNotifier<List<Expense>>([]);
  final shopExpenseKinds = ValueNotifier<List<String>>([]);
  final ownExpenseKinds = ValueNotifier<List<String>>([]);
  final cashCounts = ValueNotifier<List<CashCount>>([]);
  final productCounts = ValueNotifier<List<ProductCount>>([]);
  final reopenedDays = ValueNotifier<List<DateTime>>([]);
  final rate = ValueNotifier<Rate>(Rate(152.5, now()));
  final licensed = ValueNotifier(false);

  /// Copies made in the app. Restoring one leaves the list as it is.
  final backups = ValueNotifier<List<Backup>>([]);

  late final List<ValueNotifier<Object?>> _kept = [
    products, stockMoves, priceChanges, sales, held, purchases, returns, //
    debtors, cashMoves, opening, conversions, expenses, shopExpenseKinds,
    ownExpenseKinds, cashCounts, productCounts, reopenedDays, rate, remembered,
    licensed, categoryStore, shopStore, invoiceDesignStore, countSettings,
  ];

  // ---- What is open now ----

  final draft = ValueNotifier(const SaleDraft());

  /// Lines of the purchase being made, when it starts from a product.
  final purchaseDraft = ValueNotifier<List<Line>>([]);
  final reportPeriod = ValueNotifier<Period?>(null);
  final _openIds = ValueNotifier<Map<String, Object>>({});

  late final List<ValueNotifier<Object?>> _passing = [
    draft,
    purchaseDraft,
    reportPeriod,
    _openIds,
    backups,
    unreadNotifications, //
  ];

  /// Everything kept, as one value that a backup can hold.
  Object get memory => [for (final store in _kept) store.value];

  void restore(Object? memory) {
    final values = (memory ?? _samples) as List<Object?>;
    for (final (index, store) in _kept.indexed) {
      store.value = values[index];
    }
    draft.value = const SaleDraft();
    _openIds.value = {};
  }

  /// Back to the sample content, for tests.
  void reset() {
    restore(null);
    fillWithSamples(this);
    _samples = memory;
    reportPeriod.value = null;
    unreadNotifications.value = true;
    _openIds.value = {};
    _read = 0;
  }

  /// Days that reports and logs show. Today unless another one was picked.
  Period get period => reportPeriod.value ?? Period.today();

  // ---- The item whose screen is open ----

  void open(Object item) {
    final (kind, id) = switch (item) {
      Product(:final id) => ('product', id as Object),
      Sale(:final number) => ('sale', number),
      Purchase(:final number) => ('purchase', number),
      GoodsReturn(:final number) => ('return', number),
      DebtorData(:final id) => ('debtor', id),
      CashMove(:final number) => ('cash', number),
      Expense(:final number) => ('expense', number),
      CashCount(:final number) => ('cashCount', number),
      ProductCount(:final number) => ('productCount', number),
      _ => (item.runtimeType.toString(), item),
    };
    _openIds.value = {..._openIds.value, kind: id};
  }

  T _opened<T>(
    String kind,
    List<T> all,
    Object Function(T) id, [
    Object? usual,
  ]) {
    final wanted = _openIds.value[kind] ?? usual;
    return all.where((item) => id(item) == wanted).firstOrNull ?? all.first;
  }

  /// The last opened value of a type without an id, such as a [StockMove].
  T? opened<T>() => _openIds.value['$T'] as T?;

  Product get product =>
      _opened('product', products.value, (p) => p.id, 'milk');
  Sale get sale => _opened('sale', sales.value, (s) => s.number, 1042);
  Purchase get purchase =>
      _opened('purchase', purchases.value, (p) => p.number, 207);
  GoodsReturn get goodsReturn =>
      _opened('return', returns.value, (r) => r.number, 87);
  DebtorData get debtor => _opened('debtor', debtors.value, (d) => d.id);
  CashMove get cashMove => _opened(
    'cash',
    cashMoves.value,
    (m) => m.number,
    cashMoves.value
        .where((m) => m.kind == CashKind.deposit)
        .firstOrNull
        ?.number,
  );
  Expense get expense => _opened('expense', expenses.value, (e) => e.number, 8);
  CashCount get cashCount =>
      _opened('cashCount', cashCounts.value, (c) => c.number);
  ProductCount get productCount => _opened(
    'productCount',
    productCounts.value,
    (c) => c.number,
    productCounts.value.where((c) => c.approved).firstOrNull?.number,
  );

  // ---- Products ----

  Iterable<Product> get activeProducts =>
      products.value.where((p) => p.isActive);
  Iterable<Product> get lowProducts => activeProducts.where((p) => p.isLow);
  Iterable<Product> get outProducts => activeProducts.where((p) => p.isOut);

  /// Days before the end when a batch counts as close to it.
  int get expiryNotice => recall<num>('stock.expiryDays', 30).round();
  bool isExpiring(Batch batch) =>
      batch.expiry != null &&
      !batch.isExpired &&
      -daysAgo(batch.expiry!) <= expiryNotice;
  Iterable<Batch> get expiringBatches =>
      activeProducts.expand((p) => p.batches).where(isExpiring);

  Iterable<Product> productsIn(String categoryId) =>
      activeProducts.where((p) => p.categoryId == categoryId);
  String countLabel(String categoryId) =>
      counted(productsIn(categoryId).length, 'منتج', 'منتجات');

  Product? productById(String id) =>
      products.value.where((p) => p.id == id).firstOrNull;
  Product? productByBarcode(String barcode) => barcode.isEmpty
      ? null
      : activeProducts
            .where(
              (p) =>
                  p.barcode == barcode ||
                  p.packs.any((pack) => pack.barcode == barcode),
            )
            .firstOrNull;

  List<Product> findProducts(String query, {String? categoryId}) => [
    for (final product in activeProducts)
      if ((categoryId == null || product.categoryId == categoryId) &&
          found(query, [
            product.name,
            product.barcode,
            categoryStore.nameOf(product.categoryId),
          ]))
        product,
  ];

  int _lastId = 0;
  String newId() => 'new-${now().microsecondsSinceEpoch}-${_lastId++}';

  /// A barcode that no product has yet.
  String newBarcode() {
    var number = 200000000001 + products.value.length;
    while (productByBarcode('$number') != null) {
      number++;
    }
    return '$number';
  }

  void addProduct(Product product) {
    final stock = product.stock;
    products.value = [product.copyWith(stock: 0), ...products.value];
    if (stock != 0) {
      moveStock(product.id, stock, 'رصيد افتتاحي', cost: product.cost);
    }
    open(product);
  }

  /// Saves [product] and records what changed in its price and cost.
  void updateProduct(Product product) {
    final old = productById(product.id);
    if (old == null) return;
    products.value = [
      for (final item in products.value) item.id == product.id ? product : item,
    ];
    priceChanges.value = [
      if (old.price != product.price)
        PriceChange(old.id, 'تعديل سعر بيع', old.price, product.price, now()),
      if (old.cost != product.cost)
        PriceChange(old.id, 'تحديث تكلفة شراء', old.cost, product.cost, now()),
      ...priceChanges.value,
    ];
  }

  void deleteProduct(Product product) => products.value = [
    for (final item in products.value)
      if (item.id != product.id) item,
  ];

  void moveStock(
    String productId,
    num quantity,
    String title, {
    DateTime? time,
    num? cost,
    String? note,
    bool damaged = false,
  }) {
    final product = productById(productId);
    if (product == null || quantity == 0) return;
    stockMoves.value = [
      StockMove(
        productId: productId,
        title: title,
        quantity: quantity,
        before: product.stock,
        time: time ?? now(),
        cost: cost,
        note: note,
        damaged: damaged,
      ),
      ...stockMoves.value,
    ];
    products.value = [
      for (final item in products.value)
        item.id == productId
            ? item.copyWith(stock: item.stock + quantity)
            : item,
    ];
  }

  /// Opens the document that [title] of a movement names, such as
  /// «فاتورة بيع #1042», and gives the path of its screen.
  String? openSource(String title) {
    final number = amountIn(title.split('#').last);
    final (Object? item, path) = title.contains('مرتجع')
        ? (
            returns.value.where((r) => r.number == number).firstOrNull,
            '/returns/details',
          )
        : title.contains('شراء')
        ? (
            purchases.value.where((p) => p.number == number).firstOrNull,
            '/purchases/invoice',
          )
        : (
            sales.value.where((s) => s.number == number).firstOrNull,
            '/sales/invoice',
          );
    if (!title.contains('#') || item == null) return null;
    open(item);
    return path;
  }

  Iterable<StockMove> movesOf(Product product) =>
      stockMoves.value.where((m) => m.productId == product.id);

  // ---- Money ----

  /// Puts the rate of the service back. Always the sample one for now.
  void updateRate() {
    rate.value = Rate(152.5, now());
    remember('rate.failed', false);
  }

  num balance(Account account) =>
      opening.value[account.index] +
      cashMoves.value
          .where((m) => m.account == account)
          .fold<num>(0, (sum, m) => sum + m.amount);
  List<num> get balances => [for (final a in Account.values) balance(a)];
  num get worth => CashCount.worth(balances, rate.value.value);

  /// What all the accounts held when the day of [time] began, in pounds.
  num worthBefore(DateTime time) => CashCount.worth([
    for (final account in Account.values)
      cashMoves.value
          .where((m) => m.account == account && m.time.isBefore(dayOf(time)))
          .fold<num>(opening.value[account.index], (sum, m) => sum + m.amount),
  ], rate.value.value);

  /// Work days before today, newest first.
  List<DateTime> get pastDays {
    final first = cashMoves.value.fold(
      now(),
      (first, m) => m.time.isBefore(first) ? m.time : first,
    );
    return [
      for (var ago = 1; ago <= daysAgo(first); ago++)
        dayOf(now()).subtract(Duration(days: ago)),
    ];
  }

  bool isOpenDay(DateTime day) =>
      daysAgo(day) == 0 || reopenedDays.value.contains(dayOf(day));

  /// Hours of the work day, from the settings.
  (String, String) get workHours =>
      (recall('day.open', '08:00'), recall('day.close', '22:00'));

  CashMove moveCash(
    CashKind kind,
    String title,
    Account account,
    num amount, {
    DateTime? time,
    String note = '',
    String reference = '',
  }) {
    final move = CashMove(
      number: (cashMoves.value.firstOrNull?.number ?? 0) + 1,
      kind: kind,
      title: title,
      account: account,
      amount: amount,
      before: balance(account),
      time: time ?? now(),
      note: note,
      reference: reference,
    );
    if (amount != 0) cashMoves.value = [move, ...cashMoves.value];
    return move;
  }

  /// Takes back what [move] did and marks it.
  void cancelCashMove(CashMove move) {
    _swapCash(move.copyWith(cancelled: true));
    moveCash(
      CashKind.correction,
      'إلغاء ${move.title}',
      move.account,
      -move.amount,
      reference: move.id,
    );
  }

  void correctCashMove(CashMove move, num amount) {
    final right = move.amount < 0 ? -amount : amount;
    _swapCash(move.copyWith(correctedTo: right));
    moveCash(
      CashKind.correction,
      'تصحيح ${move.title}',
      move.account,
      right - (move.correctedTo ?? move.amount),
      reference: move.id,
    );
  }

  void _swapCash(CashMove move) => cashMoves.value = [
    for (final item in cashMoves.value)
      item.number == move.number ? move : item,
  ];

  void convert(Conversion conversion) {
    conversions.value = [conversion, ...conversions.value];
    final sign = conversion.toPounds ? 1 : -1;
    for (final (account, amount) in [
      (Account.dollars, -sign * conversion.usd),
      (Account.pounds, sign * conversion.syp),
    ]) {
      moveCash(
        CashKind.conversion,
        'تحويل عملة',
        account,
        amount,
        time: conversion.time,
        note: conversion.toPounds ? 'دولار إلى ليرة' : 'ليرة إلى دولار',
      );
    }
  }

  // ---- Debts ----

  Iterable<DebtorData> get activeDebtors =>
      debtors.value.where((d) => !d.archived);
  num get totalDebt => activeDebtors.fold(0, (sum, d) => sum + d.balance);

  /// Received from debtors today, in pounds.
  num get debtPaidToday => debtors.value
      .expand((d) => d.ledger)
      .where(
        (e) =>
            e.kind == LedgerKind.payment && !e.reversed && daysAgo(e.time) == 0,
      )
      .fold(0, (sum, e) => sum - e.amount);

  DebtorData? debtorNamed(String? name) =>
      debtors.value.where((d) => d.name == name).firstOrNull;

  void addDebtor(DebtorData debtor) {
    debtors.value = [debtor, ...debtors.value];
    open(debtor);
  }

  void updateDebtor(DebtorData debtor) => debtors.value = [
    for (final item in debtors.value) item.id == debtor.id ? debtor : item,
  ];

  void addToLedger(DebtorData debtor, LedgerEntry entry) {
    final current = debtors.value.firstWhere((d) => d.id == debtor.id);
    updateDebtor(current.copyWith(ledger: [...current.ledger, entry]));
  }

  /// Receives [amount] pounds from [debtor]. [given] is what was handed over,
  /// in the currency of [account].
  void payDebt(DebtorData debtor, num amount, Account account, num given) {
    addToLedger(
      debtor,
      LedgerEntry(LedgerKind.payment, -amount, now(), method: account.method),
    );
    moveCash(CashKind.debt, 'تسديد دين', account, given, note: debtor.name);
  }

  /// Gives the movement [entry] the right amount. Money that was received
  /// follows it.
  void correctLedger(DebtorData debtor, LedgerEntry entry, num amount) {
    final right = entry.amount < 0 ? -amount : amount;
    _swapEntry(
      debtor,
      entry,
      entry.copyWith(
        amount: right,
        note: 'صُحّح من ${money(entry.amount.abs())}',
      ),
    );
    _moveDebtCash(debtor, entry, entry.amount - right, 'تصحيح تسديد');
  }

  void reverseLedger(DebtorData debtor, LedgerEntry entry) {
    _swapEntry(debtor, entry, entry.copyWith(reversed: true));
    _moveDebtCash(debtor, entry, entry.amount, 'عكس تسديد');
  }

  void _swapEntry(DebtorData debtor, LedgerEntry old, LedgerEntry entry) =>
      updateDebtor(
        debtor.copyWith(
          ledger: [for (final e in debtor.ledger) e == old ? entry : e],
        ),
      );

  void _moveDebtCash(
    DebtorData debtor,
    LedgerEntry entry,
    num amount,
    String title,
  ) {
    if (entry.kind != LedgerKind.payment) return;
    final account = Account.of(entry.method, entry.method);
    moveCash(
      CashKind.correction,
      title,
      account,
      _inAccount(account, amount),
      note: debtor.name,
    );
  }

  // ---- The sale being made ----

  /// Products that the stand-in for the camera reads, one after another.
  static const _belt = [
    'حليب كامل الدسم', 'زيت نباتي', 'مياه معدنية', 'سكر أبيض 1 كغ', //
    'بسكويت سادة', 'عصير برتقال', 'صابون يدين', 'شوكولا بالحليب',
  ];
  int _read = 0;

  /// The product under the camera. Stands in for reading a real barcode.
  Product readBarcode() {
    final active = activeProducts.toList();
    final name = _belt[_read % _belt.length];
    _read++;
    return active.where((p) => p.name == name).firstOrNull ?? active.first;
  }

  void startDraft() => draft.value = const SaleDraft();

  void holdDraft() {
    if (draft.value.isEmpty) return;
    held.value = [
      HeldSale(now(), draft.value.lines, draft.value.discountValue),
      ...held.value,
    ];
    startDraft();
  }

  /// Opens a held invoice again. The one being made takes its place.
  void resume(HeldSale sale) {
    holdDraft();
    dropHeld(sale);
    draft.value = SaleDraft(lines: sale.lines, discount: sale.discount);
  }

  void dropHeld(HeldSale sale) => held.value = [
    for (final item in held.value)
      if (item != sale) item,
  ];

  /// Lines whose product has a new price since they were added.
  Iterable<Line> get oldPrices => draft.value.lines.where((line) {
    final product = productById(line.productId);
    return product != null && product.price != line.price;
  });

  /// Lines that ask for more than the stock holds.
  Iterable<Line> get shortLines => draft.value.lines.where(
    (line) => line.quantity > (productById(line.productId)?.stock ?? 0),
  );

  /// The first product in the sale with an expired batch.
  (Product, Batch)? get expiredInDraft {
    for (final line in draft.value.lines) {
      final product = productById(line.productId);
      for (final batch in product?.batches ?? const <Batch>[]) {
        if (batch.isExpired && batch.quantity > 0) return (product!, batch);
      }
    }
    return null;
  }

  // ---- Sales ----

  /// What was sold in [period] without what came back.
  num netSales(Period period) =>
      sales.value
          .where((s) => !s.cancelled && period.contains(s.time))
          .fold<num>(0, (sum, s) => sum + s.total) -
      returns.value
          .where(
            (r) =>
                !r.cancelled &&
                r.ofSale &&
                r.kind != ReturnKind.exchange &&
                period.contains(r.time),
          )
          .fold<num>(0, (sum, r) => sum + r.total);

  int get nextSale => _next(sales.value.map((s) => s.number), 1);

  /// Records a finished sale everywhere it shows.
  Sale addSale(Sale sale, {List<Paid> received = const []}) {
    sales.value = [sale, ...sales.value];
    for (final line in sale.lines) {
      moveStock(
        line.productId,
        -line.quantity,
        'فاتورة بيع #${sale.number}',
        time: sale.time,
        cost: productById(line.productId)?.cost,
      );
    }
    for (final part in received) {
      moveCash(
        CashKind.sale,
        sale.title,
        part.account,
        part.amount,
        time: sale.time,
        reference: '#${sale.number}',
      );
    }
    final debtor = debtorNamed(sale.customer);
    if (debtor != null && sale.debt > 0) {
      addToLedger(
        debtor,
        LedgerEntry(
          LedgerKind.sale,
          sale.debt,
          sale.time,
          invoice: '${sale.number}',
        ),
      );
    }
    open(sale);
    return sale;
  }

  /// Returns made from [sale] that still stand.
  Iterable<GoodsReturn> returnsOfSale(Sale sale) => returns.value.where(
    (r) => r.ofSale && r.source == sale.number && !r.cancelled,
  );

  /// How much of [line] can still come back.
  num returnableOf(Iterable<GoodsReturn> done, Line line) =>
      line.quantity -
      done
          .expand((r) => r.lines)
          .where((l) => l.productId == line.productId)
          .pieces;

  void cancelSale(Sale sale) {
    _swapSale(sale.copyWith(cancelled: true));
    for (final line in sale.lines) {
      moveStock(
        line.productId,
        line.quantity,
        'إلغاء فاتورة بيع #${sale.number}',
      );
    }
    moveCash(
      CashKind.correction,
      'إلغاء بيع',
      Account.of(sale.method, sale.method),
      -_inAccount(Account.of(sale.method, sale.method), sale.paid),
      reference: '#${sale.number}',
    );
    _easeDebt(sale.customer, sale.debt, 'إلغاء الفاتورة #${sale.number}');
  }

  void correctSale(Sale sale, List<Line> lines, {num? discount}) {
    final total = lines.total - (discount ?? sale.discount);
    final right = sale.copyWith(
      lines: lines,
      discount: discount,
      paid: sale.debt > 0 && sale.paid < total ? sale.paid : total,
    );
    _swapSale(right);
    for (final line in sale.lines) {
      final now = lines.where((l) => l.productId == line.productId).pieces;
      moveStock(
        line.productId,
        line.quantity - now,
        'تصحيح فاتورة بيع #${sale.number}',
      );
    }
    moveCash(
      CashKind.correction,
      'تصحيح بيع',
      Account.of(sale.method, sale.method),
      _inAccount(Account.of(sale.method, sale.method), right.paid - sale.paid),
      reference: '#${sale.number}',
    );
    _easeDebt(
      sale.customer,
      sale.debt - right.debt,
      'تصحيح الفاتورة #${sale.number}',
    );
  }

  /// Takes a sale out of the list. Only for one that is cancelled.
  void removeSale(Sale sale) => sales.value = [
    for (final item in sales.value)
      if (item.number != sale.number) item,
  ];

  void _swapSale(Sale sale) => sales.value = [
    for (final item in sales.value) item.number == sale.number ? sale : item,
  ];

  void _easeDebt(String? customer, num amount, String note) {
    final debtor = debtorNamed(customer);
    if (debtor == null || amount == 0) return;
    addToLedger(
      debtor,
      LedgerEntry(LedgerKind.saleReturn, -amount, now(), note: note),
    );
  }

  /// [amount] of pounds, in the currency of [account].
  num _inAccount(Account account, num amount) =>
      account == Account.dollars ? amount / rate.value.value : amount;

  // ---- Purchases ----

  int get nextPurchase => _next(purchases.value.map((p) => p.number), 1);

  Iterable<Purchase> get unpaidPurchases =>
      purchases.value.where((p) => !p.cancelled && p.due > 0);
  num get totalDue => unpaidPurchases.fold(0, (sum, p) => sum + p.due);

  Purchase addPurchase(Purchase purchase, {List<Paid> given = const []}) {
    purchases.value = [purchase, ...purchases.value];
    for (final line in purchase.lines) {
      moveStock(
        line.productId,
        line.quantity,
        'فاتورة شراء #${purchase.number}',
        time: purchase.time,
        cost: line.price,
      );
      final product = productById(line.productId);
      if (product != null && product.cost != line.price) {
        updateProduct(product.copyWith(cost: line.price));
      }
    }
    for (final part in given) {
      moveCash(
        CashKind.purchase,
        'فاتورة شراء',
        part.account,
        -part.amount,
        time: purchase.time,
        reference: '#${purchase.number}',
      );
    }
    open(purchase);
    return purchase;
  }

  void payPurchase(
    Purchase purchase,
    num amount,
    Account account, {
    DateTime? time,
  }) {
    updatePurchase(
      purchase.copyWith(
        payments: [
          ...purchase.payments,
          PurchasePayment(amount, time ?? now(), account.method),
        ],
      ),
    );
    moveCash(
      CashKind.purchase,
      'تسديد مستحق شراء',
      account,
      -_inAccount(account, amount),
      time: time,
      reference: '#${purchase.number}',
    );
  }

  void updatePurchase(Purchase purchase) => purchases.value = [
    for (final item in purchases.value)
      item.number == purchase.number ? purchase : item,
  ];

  Iterable<GoodsReturn> returnsOfPurchase(Purchase purchase) =>
      returns.value.where(
        (r) =>
            r.kind == ReturnKind.purchase &&
            r.source == purchase.number &&
            !r.cancelled,
      );

  void cancelPurchase(Purchase purchase) {
    updatePurchase(purchase.copyWith(cancelled: true));
    for (final line in purchase.lines) {
      moveStock(
        line.productId,
        -line.quantity,
        'إلغاء فاتورة شراء #${purchase.number}',
      );
    }
    for (final payment in purchase.payments) {
      final account = Account.of(payment.method, payment.method);
      moveCash(
        CashKind.correction,
        'إلغاء شراء',
        account,
        _inAccount(account, payment.amount),
        reference: '#${purchase.number}',
      );
    }
  }

  void correctPurchase(Purchase purchase, List<Line> lines) {
    updatePurchase(purchase.copyWith(lines: lines));
    for (final line in purchase.lines) {
      final now = lines.where((l) => l.productId == line.productId).pieces;
      moveStock(
        line.productId,
        now - line.quantity,
        'تصحيح فاتورة شراء #${purchase.number}',
      );
    }
  }

  // ---- Returns ----

  int get nextReturn => _next(returns.value.map((r) => r.number), 1);

  /// Saves a return. What is not refunded in money lowers the debt behind the
  /// invoice: the customer's, or what is still due on a purchase.
  GoodsReturn addReturn(GoodsReturn item, {Account account = Account.pounds}) {
    returns.value = [item, ...returns.value];
    final sign = item.ofSale ? 1 : -1;
    for (final line in item.lines) {
      if (line.damaged) continue;
      moveStock(
        line.productId,
        sign * line.quantity,
        '${item.kind.label} #${item.number}',
        time: item.time,
      );
    }
    final replacement = item.replacement;
    if (replacement != null) {
      moveStock(
        replacement.productId,
        -replacement.quantity,
        'استبدال #${item.number}',
        time: item.time,
      );
    }
    moveCash(
      CashKind.refund,
      item.kind.label,
      account,
      _inAccount(account, -sign * (item.refund ?? item.total)),
      time: item.time,
      reference: '#${item.number}',
    );
    _credit(item, item.credit, 'مرتجع #${item.number}');
    open(item);
    return item;
  }

  /// Takes [amount] of a return off the debt behind its invoice.
  void _credit(GoodsReturn item, num amount, String note) {
    if (amount == 0) return;
    if (item.kind == ReturnKind.purchase) {
      for (final purchase in purchases.value) {
        if (purchase.number != item.source) continue;
        updatePurchase(purchase.copyWith(returned: purchase.returned + amount));
        break;
      }
    } else {
      final sale = sales.value.where((s) => s.number == item.source);
      _easeDebt(sale.firstOrNull?.customer, amount, note);
    }
  }

  void updateReturn(GoodsReturn item) => returns.value = [
    for (final old in returns.value) old.number == item.number ? item : old,
  ];

  void cancelReturn(GoodsReturn item) {
    updateReturn(item.copyWith(cancelled: true));
    final sign = item.ofSale ? 1 : -1;
    for (final line in item.lines) {
      if (line.damaged) continue;
      moveStock(
        line.productId,
        -sign * line.quantity,
        'إلغاء مرتجع #${item.number}',
      );
    }
    final replacement = item.replacement;
    if (replacement != null) {
      moveStock(
        replacement.productId,
        replacement.quantity,
        'إلغاء استبدال #${item.number}',
      );
    }
    final account = Account.of(item.method, item.method);
    moveCash(
      CashKind.correction,
      'إلغاء مرتجع',
      account,
      _inAccount(account, sign * (item.refund ?? item.total)),
      reference: '#${item.number}',
    );
    _credit(item, -item.credit, 'إلغاء مرتجع #${item.number}');
  }

  void correctReturn(GoodsReturn item, List<Line> lines) {
    final before = item.refund ?? item.total;
    final gone = item.total - lines.total;
    final credit = item.credit < lines.total ? item.credit : lines.total;
    final right = item.copyWith(
      lines: lines,
      refund: item.kind == ReturnKind.exchange
          ? before - gone
          : lines.total - credit,
    );
    updateReturn(right);
    final sign = item.ofSale ? 1 : -1;
    for (final line in item.lines) {
      if (line.damaged) continue;
      final now = lines.where((l) => l.productId == line.productId).pieces;
      moveStock(
        line.productId,
        sign * (now - line.quantity),
        'تصحيح مرتجع #${item.number}',
      );
    }
    final account = Account.of(item.method, item.method);
    moveCash(
      CashKind.correction,
      'تصحيح مرتجع',
      account,
      _inAccount(account, sign * (before - right.refund!)),
      reference: '#${item.number}',
    );
    _credit(item, right.credit - item.credit, 'تصحيح مرتجع #${item.number}');
  }

  // ---- Expenses ----

  Iterable<Expense> expensesOf({required bool personal}) =>
      expenses.value.where((e) => e.personal == personal && !e.cancelled);

  Expense addExpense(Expense expense) {
    expenses.value = [expense, ...expenses.value];
    if (!expense.ownMoney) {
      moveCash(
        CashKind.expense,
        expense.name,
        expense.account,
        _inAccount(expense.account, -expense.amount),
        time: expense.time,
        reference: expense.id,
      );
    }
    open(expense);
    return expense;
  }

  int get nextExpense => _next(expenses.value.map((e) => e.number), 1);

  void updateExpense(Expense expense) {
    final old = expenses.value.firstWhere((e) => e.number == expense.number);
    expenses.value = [
      for (final item in expenses.value)
        item.number == expense.number ? expense : item,
    ];
    final title = '${expense.cancelled ? 'إلغاء' : 'تعديل'} ${expense.name}';
    // What each of them took out of the shop's money.
    num taken(Expense item) =>
        item.ownMoney || item.cancelled ? 0 : item.amount;
    if (old.account == expense.account) {
      _payExpense(expense, title, taken(expense) - taken(old));
    } else {
      _payExpense(old, title, -taken(old));
      _payExpense(expense, title, taken(expense));
    }
  }

  void _payExpense(Expense expense, String title, num amount) => moveCash(
    CashKind.expense,
    title,
    expense.account,
    _inAccount(expense.account, -amount),
    reference: expense.id,
  );

  ValueNotifier<List<String>> expenseKinds({required bool personal}) =>
      personal ? ownExpenseKinds : shopExpenseKinds;

  // ---- Counts ----

  int get nextCashCount => _next(cashCounts.value.map((c) => c.number), 1);
  int get nextProductCount =>
      _next(productCounts.value.map((c) => c.number), 1);

  void addCashCount(CashCount count) {
    cashCounts.value = [count, ...cashCounts.value];
    for (final account in Account.values) {
      moveCash(
        CashKind.count,
        'تسوية جرد',
        account,
        count.difference(account),
        reference: count.id,
      );
    }
    open(count);
  }

  void correctCashCount(CashCount count, Account account, num actual) {
    final change = actual - count.actual[account.index];
    cashCounts.value = [
      for (final item in cashCounts.value)
        item.number == count.number ? item.withActual(account, actual) : item,
    ];
    moveCash(
      CashKind.correction,
      'تصحيح جرد',
      account,
      change,
      reference: count.id,
    );
  }

  /// Saves a count. The stock follows it once it is approved.
  void saveProductCount(ProductCount count) {
    productCounts.value = [
      count,
      for (final item in productCounts.value)
        if (item.number != count.number) item,
    ];
    if (count.approved) {
      for (final line in count.done) {
        moveStock(line.productId, line.difference, 'تسوية جرد ${count.id}');
      }
    }
    open(count);
  }

  void correctProductCount(ProductCount count, CountLine line, num counted) {
    productCounts.value = [
      for (final item in productCounts.value)
        item.number == count.number
            ? item.copyWith(
                lines: [
                  for (final old in item.lines)
                    old.productId == line.productId
                        ? CountLine(
                            old.productId,
                            old.name,
                            old.recorded,
                            counted,
                          )
                        : old,
                ],
              )
            : item,
    ];
    moveStock(
      line.productId,
      counted - (line.counted ?? line.recorded),
      'تصحيح جرد ${count.id}',
    );
  }

  // ---- Backups ----

  Backup? get lastBackup => backups.value.where((b) => !b.failed).firstOrNull;

  /// The copy whose screen is open, or the last good one.
  Backup? get backup => opened<Backup>() ?? lastBackup;

  /// Name of the shop inside [backup]. The sample copies hold the sample shop.
  String shopNameIn(Backup backup) {
    final values = (backup.memory ?? _samples) as List<Object?>;
    return (values[_kept.indexOf(shopStore)]! as ShopData).name;
  }

  Backup makeBackup({bool automatic = false}) {
    final backup = Backup(
      time: now(),
      megabytes: 8.4,
      automatic: automatic,
      memory: memory,
    );
    backups.value = [backup, ...backups.value];
    open(backup);
    return backup;
  }

  static int _next(Iterable<int> numbers, int first) =>
      numbers.fold(first - 1, (most, n) => n > most ? n : most) + 1;
}

final shop = Shop();

/// Lets every screen below it follow the shop.
class ShopScope extends InheritedNotifier<Shop> {
  ShopScope({super.key, required super.child}) : super(notifier: shop);
}

extension ShopOf on BuildContext {
  /// The shop. The calling widget is built again when anything in it changes,
  /// so use it in `build`, and the global [shop] in callbacks.
  Shop get shop =>
      dependOnInheritedWidgetOfExactType<ShopScope>()?.notifier ?? _everywhere;
}

Shop get _everywhere => shop;
