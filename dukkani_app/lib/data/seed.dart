import 'shop.dart';

/// Sample content, close to what the design shows. Each invoice goes through
/// the same methods as a new one, so stock, money and debts agree with it.
void fillWithSamples(Shop shop) {
  final today = dayOf(now());
  final minutes = now().hour * 60 + now().minute;

  /// A time of a past day, or of today. Early in the morning the times of
  /// today move closer together, so none is in the future.
  DateTime at(int days, int hour, [int minute = 0]) {
    var time = hour * 60 + minute;
    if (days == 0 && minutes < 11 * 60) time = time * minutes ~/ (11 * 60);
    return today.subtract(Duration(days: days)).add(Duration(minutes: time));
  }

  shop
    ..stockMoves.value = []
    ..priceChanges.value = []
    ..sales.value = []
    ..held.value = []
    ..purchases.value = []
    ..returns.value = []
    ..debtors.value = []
    ..cashMoves.value = []
    ..conversions.value = []
    ..expenses.value = []
    ..reopenedDays.value = []
    ..licensed.value = false
    ..rate.value = Rate(152.5, at(0, 10, 40));

  final names = <String, Product>{};
  for (final (index, row) in _products.indexed) {
    final (category, name, price, cost, stock, minimum) = row;
    names[name] = Product(
      id: name == 'حليب كامل الدسم' ? 'milk' : 'p${index + 1}',
      name: name,
      categoryId: category,
      price: price,
      cost: cost,
      stock: stock,
      minimum: minimum,
      barcode:
          '${name == 'حليب كامل الدسم' ? 6291041500213 : 6291041501001 + index * 7}',
      hasPhoto: name == 'حليب كامل الدسم',
      tracksBatches: name == 'حليب كامل الدسم',
    );
  }

  List<Line> lines(List<(String, num, num)> rows, {bool damaged = false}) => [
    for (final (name, quantity, price) in rows)
      Line(names[name]!.id, name, quantity, price, damaged: damaged),
  ];

  final sales = [
    (
      1024,
      at(4, 11, 20),
      null,
      null,
      [('قهوة عربية', 20, 65), ('متة 250 غ', 30, 38), ('شاي أسود', 20, 48)],
    ),
    (
      1025,
      at(4, 18, 5),
      null,
      null,
      [('أرز 1 كغ', 30, 55), ('زيت نباتي', 15, 90)],
    ),
    (
      1026,
      at(3, 12, 40),
      null,
      null,
      [('دجاج مجمد', 30, 120), ('برغر لحم', 15, 90)],
    ),
    (
      1027,
      at(3, 19, 15),
      null,
      null,
      [('حليب كامل الدسم', 40, 35), ('جبنة بيضاء', 20, 70)],
    ),
    (
      1028,
      at(2, 11, 10),
      'أبو سامر الحلبي',
      0,
      [
        ('زيت نباتي', 20, 90),
        ('أرز 1 كغ', 8, 55),
        ('حليب كامل الدسم', 8, 35),
        ('مياه معدنية', 10, 8),
      ],
    ),
    (
      1029,
      at(2, 17, 30),
      null,
      null,
      [('سائل جلي', 20, 32), ('معجون أسنان', 20, 28), ('شامبو 400 مل', 10, 62)],
    ),
    (
      1030,
      at(1, 9, 45),
      null,
      null,
      [('مياه معدنية', 60, 8), ('عصير تفاح', 20, 50)],
    ),
    (
      1031,
      at(1, 13, 5),
      'خالد المنجد',
      0,
      [
        ('دجاج مجمد', 10, 120),
        ('جبنة قشقوان', 10, 95),
        ('شوكولا بالحليب', 4, 25),
      ],
    ),
    (
      1032,
      at(1, 14, 20),
      null,
      null,
      [('سكر أبيض 1 كغ', 30, 42), ('طحين 1 كغ', 25, 32)],
    ),
    (
      1033,
      at(1, 15, 30),
      null,
      null,
      [('حليب كامل الدسم', 30, 35), ('لبنة 500 غ', 15, 45)],
    ),
    (
      1034,
      at(1, 16, 10),
      'محمد العلي',
      0,
      [('قهوة عربية', 20, 65), ('متة 250 غ', 10, 38), ('جبنة بيضاء', 1, 70)],
    ),
    (
      1035,
      at(1, 20, 45),
      null,
      null,
      [('مشروب غازي', 50, 15), ('ويفر بالبندق', 40, 8)],
    ),
    (1036, at(0, 7, 55), null, null, [('شوكولا بالحليب', 8, 25)]),
    (
      1037,
      at(0, 8, 10),
      'محمد العلي',
      500,
      [('دجاج مجمد', 5, 120), ('برغر لحم', 3, 90), ('بازلاء مجمدة', 2, 40)],
    ),
    (
      1038,
      at(0, 8, 40),
      null,
      null,
      [('قهوة عربية', 5, 65), ('عصير برتقال', 6, 50)],
    ),
    (
      1039,
      at(0, 9, 15),
      null,
      null,
      [('لبنة 500 غ', 4, 45), ('حليب كامل الدسم', 4, 35), ('موز 1 كغ', 1, 30)],
    ),
    (
      1040,
      at(0, 9, 30),
      'خالد المنجد',
      0,
      [
        ('مسحوق غسيل', 4, 85),
        ('شامبو 400 مل', 6, 60),
        ('جبنة بيضاء', 1, 70),
        ('عصير برتقال', 1, 50),
      ],
    ),
    (
      1041,
      at(0, 10, 12),
      'أبو سامر الحلبي',
      485,
      [
        ('زيت نباتي', 6, 90),
        ('شاي أسود', 10, 48),
        ('سكر أبيض 1 كغ', 5, 42),
        ('أرز 1 كغ', 1, 55),
      ],
    ),
    (
      1042,
      at(0, 10, 45),
      null,
      null,
      [('حليب كامل الدسم', 6, 35), ('أرز 1 كغ', 4, 60)],
    ),
  ];
  final purchases = [
    (
      200,
      at(4, 9, 0),
      'توريد أغذية',
      [2880],
      [('أرز 1 كغ', 40, 45), ('سكر أبيض 1 كغ', 30, 36)],
    ),
    (
      201,
      at(2, 9, 30),
      'توريد مشروبات',
      [1440],
      [('مياه معدنية', 100, 6), ('متة 250 غ', 30, 28)],
    ),
    (
      202,
      at(0, 7, 55),
      'توريد بضائع متنوعة',
      <int>[],
      [('شامبو 400 مل', 10, 45), ('قهوة عربية', 10, 54)],
    ),
    (
      203,
      at(0, 8, 10),
      'توريد خضار وفواكه',
      [560],
      [('بطاطا 1 كغ', 40, 7), ('بندورة 1 كغ', 28, 10)],
    ),
    (
      204,
      at(0, 8, 40),
      'توريد حلويات',
      [750],
      [('شوكولا بالحليب', 50, 18), ('بسكويت سادة', 50, 7)],
    ),
    (
      205,
      at(0, 9, 15),
      'توريد ألبان',
      [850],
      [('حليب كامل الدسم', 20, 28), ('قشطة', 10, 16), ('جبنة قشقوان', 2, 65)],
    ),
    (
      206,
      at(0, 9, 30),
      'توريد منظفات',
      <int>[],
      [
        ('أكياس نفايات', 50, 14),
        ('معقم أرضيات', 25, 38),
        ('منظف زجاج', 25, 22),
        ('كلور 1 لتر', 40, 15),
        ('إسفنج جلي', 100, 4),
      ],
    ),
    (
      207,
      at(0, 10, 12),
      'توريد مشروبات',
      [500, 250],
      [('عصير برتقال', 20, 50), ('عصير تفاح', 15, 50)],
    ),
    (
      208,
      at(0, 10, 45),
      'توريد أغذية',
      [2400],
      [('زيت نباتي', 20, 72), ('طحين 1 كغ', 40, 24)],
    ),
  ];
  final returned = [
    (
      81,
      at(0, 8, 15),
      ReturnKind.sale,
      1037,
      'مرتجع مجمدات',
      [('بازلاء مجمدة', 2, 40)],
    ),
    (
      82,
      at(0, 9, 40),
      ReturnKind.purchase,
      206,
      'مرتجع منظفات',
      [('كلور 1 لتر', 30, 15)],
    ),
    (
      83,
      at(0, 9, 25),
      ReturnKind.sale,
      1039,
      'مرتجع ألبان تالفة',
      [('لبنة 500 غ', 4, 45)],
    ),
    (
      84,
      at(0, 9, 30),
      ReturnKind.standalone,
      null,
      'مرتجع حلويات',
      [('شوكولا بالحليب', 4, 25)],
    ),
    (
      85,
      at(0, 9, 50),
      ReturnKind.exchange,
      1040,
      'استبدال منتج',
      [('شامبو 400 مل', 2, 60)],
    ),
    (
      86,
      at(0, 10, 15),
      ReturnKind.purchase,
      207,
      'مرتجع مشروبات',
      [('عصير برتقال', 10, 50), ('عصير تفاح', 6, 50)],
    ),
    (
      87,
      at(0, 10, 50),
      ReturnKind.sale,
      1042,
      'مرتجع مواد غذائية',
      [('حليب كامل الدسم', 2, 35), ('أرز 1 كغ', 3, 60)],
    ),
  ];

  // The stock each product had before all of this.
  final change = <String, num>{};
  void count(List<(String, num, num)> rows, int sign) {
    for (final (name, quantity, _) in rows) {
      change[name] = (change[name] ?? 0) + sign * quantity;
    }
  }

  for (final sale in sales) {
    count(sale.$5, -1);
  }
  for (final purchase in purchases) {
    count(purchase.$5, 1);
  }
  for (final item in returned) {
    if (item.$1 == 83) continue; // Damaged, so it stays out of the stock.
    count(item.$6, item.$3 == ReturnKind.purchase ? -1 : 1);
  }
  shop.products.value = [
    for (final product in names.values)
      product.copyWith(stock: product.stock - (change[product.name] ?? 0)),
  ];

  shop.debtors.value = [
    for (final (index, (name, opening)) in const [
      ('أبو سامر الحلبي', 5300),
      ('خالد المنجد', 4180),
      ('محمد العلي', 2550),
      ('أحمد الحسن', 2000),
      ('عمر الخطيب', 2350),
      ('محمود إبراهيم', 500),
    ].indexed)
      DebtorData(
        id: 'd${index + 1}',
        name: name,
        phone: index == 0 ? '099 000 0000' : null,
        address: index == 0 ? 'حي الميدان' : null,
        notes: index == 0 ? 'يفضل التسديد نهاية الأسبوع' : null,
        ledger: [
          LedgerEntry(LedgerKind.opening, opening, at(5, 9, index * 10)),
        ],
      ),
    DebtorData(
      id: 'd7',
      name: 'محمد الصالح',
      archived: true,
      ledger: [
        LedgerEntry(LedgerKind.opening, 900, at(10, 9)),
        LedgerEntry(LedgerKind.payment, -900, at(6, 12)),
      ],
    ),
  ];
  void ledger(
    int debtor,
    LedgerKind kind,
    num amount,
    DateTime time, {
    Account? account,
  }) {
    final item = shop.debtors.value[debtor];
    shop.addToLedger(item, LedgerEntry(kind, amount, time));
    if (account != null) {
      shop.moveCash(
        CashKind.debt,
        'تسديد دين',
        account,
        -amount,
        time: time,
        note: item.name,
      );
    }
  }

  void sell(int number) {
    final (_, time, customer, paid, rows) = sales.firstWhere(
      (s) => s.$1 == number,
    );
    final items = lines(rows);
    final money = paid ?? items.total;
    shop.addSale(
      Sale(
        number: number,
        time: time,
        customer: customer,
        lines: items,
        paid: money,
      ),
      received: [(account: Account.pounds, amount: money)],
    );
  }

  void buy(int number) {
    final (_, time, title, paid, rows) = purchases.firstWhere(
      (p) => p.$1 == number,
    );
    shop.addPurchase(
      Purchase(
        number: number,
        time: time,
        title: title,
        lines: lines(rows),
        payments: [
          for (final (index, amount) in paid.indexed)
            PurchasePayment(
              amount,
              time,
              index == 0 ? Account.pounds.method : Account.sham.method,
            ),
        ],
      ),
      given: [
        for (final (index, amount) in paid.indexed)
          (account: index == 0 ? Account.pounds : Account.sham, amount: amount),
      ],
    );
  }

  void giveBack(int number) {
    final (_, time, kind, source, title, rows) = returned.firstWhere(
      (r) => r.$1 == number,
    );
    shop.addReturn(
      GoodsReturn(
        number: number,
        kind: kind,
        time: time,
        title: title,
        source: source,
        lines: lines(rows, damaged: number == 83),
        refund: kind == ReturnKind.purchase || kind == ReturnKind.exchange
            ? 0
            : null,
        reason: kind == ReturnKind.standalone
            ? 'تعذر تحديد فاتورة البيع'
            : null,
        replacement: kind == ReturnKind.exchange
            ? Line(names['صابون يدين']!.id, 'صابون يدين', 1, 120)
            : null,
      ),
    );
  }

  buy(200);
  [1024, 1025, 1026, 1027].forEach(sell);
  ledger(0, LedgerKind.manual, 1200, at(3, 12, 30));
  ledger(4, LedgerKind.payment, -500, at(3, 15, 45), account: Account.pounds);
  buy(201);
  [1028, 1029].forEach(sell);
  ledger(0, LedgerKind.payment, -1000, at(2, 14, 15), account: Account.pounds);
  ledger(0, LedgerKind.waiver, -200, at(2, 17, 20));
  [1030, 1031, 1032, 1033, 1034, 1035].forEach(sell);
  ledger(0, LedgerKind.saleReturn, -300, at(1, 9, 45));
  ledger(3, LedgerKind.manual, 1100, at(1, 18, 30));
  for (final (toPounds, usd, value, hour) in const [
    (true, 30, 150, 11),
    (false, 10, 152.5, 12),
  ]) {
    shop.convert(
      Conversion(toPounds: toPounds, usd: usd, rate: value, time: at(1, hour)),
    );
  }
  shop.moveCash(
    CashKind.withdraw,
    'سحب أرباح',
    Account.pounds,
    -14000,
    time: at(1, 21),
    note: 'سحب أرباح',
  );
  buy(202);
  sell(1036);
  buy(203);
  sell(1037);
  giveBack(81);
  buy(204);
  sell(1038);
  shop.moveCash(
    CashKind.withdraw,
    'سحب شخصي',
    Account.pounds,
    -200,
    time: at(0, 9, 5),
    note: 'سحب شخصي',
  );
  buy(205);
  sell(1039);
  giveBack(83);
  buy(206);
  sell(1040);
  ledger(1, LedgerKind.payment, -1000, at(0, 9, 35), account: Account.sham);
  giveBack(82);
  giveBack(84);
  giveBack(85);
  shop.moveCash(
    CashKind.deposit,
    'إيداع فراطة',
    Account.pounds,
    1000,
    time: at(0, 10),
    note: 'فراطة',
  );
  buy(207);
  sell(1041);
  giveBack(86);
  for (final (personal, name, category, amount, account, own, hour) in const [
    (false, 'مواد تنظيف', 'تنظيف', 200, Account.sham, false, 8),
    (true, 'طعام', 'الطعام', 200, Account.pounds, true, 8),
    (true, 'مواصلات', 'المواصلات', 150, Account.pounds, false, 9),
    (true, 'مشتريات المنزل', 'المنزل', 300, Account.pounds, true, 9),
    (false, 'كهرباء', 'كهرباء وأمبيرات', 800, Account.pounds, false, 9),
    (false, 'إيجار المحل', 'إيجار', 1500, Account.pounds, false, 10),
  ]) {
    shop.addExpense(
      Expense(
        number: shop.nextExpense + (shop.expenses.value.isEmpty ? 1 : 0),
        personal: personal,
        name: name,
        category: category,
        amount: amount,
        time: at(0, hour, 20),
        account: account,
        ownMoney: own,
      ),
    );
  }
  shop.addExpense(
    Expense(
      number: 8,
      personal: false,
      name: 'أجور النقل',
      category: 'نقل',
      amount: 350,
      time: at(0, 10, 25),
      note: 'نقل البضاعة إلى المحل.',
    ),
  );
  shop.convert(
    Conversion(toPounds: true, usd: 20, rate: 152.5, time: at(0, 10, 30)),
  );
  buy(208);
  sell(1042);
  giveBack(87);

  // The balances of the design, whatever was spent above.
  final balances = shop.balances;
  final opening = [
    for (final (index, wanted) in const [10000, 40, 1300].indexed)
      shop.opening.value[index] + wanted - balances[index],
  ];
  final shift = [
    for (final account in Account.values)
      opening[account.index] - shop.opening.value[account.index],
  ];
  shop
    ..opening.value = opening
    ..cashMoves.value = [
      for (final move in shop.cashMoves.value)
        CashMove(
          number: move.number,
          kind: move.kind,
          title: move.title,
          account: move.account,
          amount: move.amount,
          before: move.before + shift[move.account.index],
          time: move.time,
          note: move.note,
          reference: move.reference,
        ),
    ];

  final milk = names['حليب كامل الدسم']!;
  final gone = at(11, 12);
  shop
    ..products.value = [
      for (final product in shop.products.value)
        product.id == milk.id
            ? product.copyWith(
                batches: [
                  Batch(
                    'دفعة B-014',
                    8,
                    expiry: at(-9, 0),
                    received: at(0, 9),
                    source: 'شراء #205',
                  ),
                  Batch(
                    'دفعة B-015',
                    12,
                    expiry: at(-20, 0),
                    received: at(0, 9),
                    source: 'شراء #205',
                  ),
                  const Batch('دفعة بلا تاريخ', 4),
                ],
                packs: const [Pack('باكيت', 6, 200), Pack('كرتونة', 24, 760)],
              )
            : switch (product.name) {
                'لبن زبادي' => product.copyWith(
                  tracksBatches: true,
                  batches: [
                    Batch(
                      'دفعة B-011',
                      3,
                      expiry: at(-3, 0),
                      received: at(4, 9),
                    ),
                  ],
                ),
                'عصير برتقال' => product.copyWith(
                  tracksBatches: true,
                  batches: [
                    Batch(
                      'دفعة B-013',
                      12,
                      expiry: at(-14, 0),
                      received: at(0, 10),
                    ),
                  ],
                ),
                'جبنة بيضاء' => product.copyWith(
                  tracksBatches: true,
                  batches: [
                    Batch(
                      'دفعة B-009',
                      3,
                      expiry: at(2, 0),
                      received: at(20, 10),
                    ),
                  ],
                ),
                _ => product,
              },
      for (final (id, name, state, days) in const [
        ('old1', 'عصير تفاح قديم', ProductState.archived, 2),
        ('old2', 'شاي بالأعشاب', ProductState.archived, 9),
        ('old3', 'منتج تجريبي', ProductState.trashed, 2),
      ])
        Product(
          id: id,
          name: name,
          categoryId: 'drinks',
          price: 20,
          cost: 15,
          state: state,
          movedAt: at(days, 12),
        ),
    ]
    ..priceChanges.value = [
      PriceChange(milk.id, 'تعديل سعر بيع', 32, 35, at(1, 10)),
      PriceChange(milk.id, 'تحديث تكلفة شراء', 26, 28, at(2, 9)),
      PriceChange(milk.id, 'تعديل سعر بيع', 30, 32, gone),
      ...shop.priceChanges.value,
    ]
    ..held.value = [
      HeldSale(
        at(0, 10, 42),
        lines([('حليب كامل الدسم', 2, 35), ('سكر أبيض 1 كغ', 1, 42)]),
        0,
      ),
      HeldSale(
        at(0, 9, 15),
        lines([('قهوة عربية', 2, 65), ('شوكولا بالحليب', 6, 25)]),
        0,
      ),
    ]
    ..shopExpenseKinds.value = const [
      'ضرائب مدفوعة', 'إيجار', 'كهرباء وأمبيرات', 'رواتب', 'نقل', 'صيانة', //
      'اتصالات', 'تنظيف', 'أكياس وتغليف', 'أخرى',
    ]
    ..ownExpenseKinds.value = const [
      'المنزل', 'الطعام', 'المواصلات', 'الصحة', 'الملابس', 'التعليم', //
    ]
    ..cashCounts.value = [
      CashCount(
        number: 12,
        time: at(0, 7, 30),
        expected: const [10000, 40, 1300],
        actual: const [9950, 40, 1350],
        rate: 152.5,
      ),
      CashCount(
        number: 11,
        time: at(1, 22),
        expected: const [9400, 40, 1300],
        actual: const [9400, 40, 1300],
        rate: 152.5,
      ),
      CashCount(
        number: 10,
        time: at(2, 22),
        expected: const [8800, 20, 1000],
        actual: const [8780, 20, 1000],
        rate: 152,
      ),
    ];

  List<CountLine> counted(
    String category,
    Map<String, num> differences, {
    int? upTo,
  }) => [
    for (final (index, product)
        in names.values.where((p) => p.categoryId == category).indexed)
      CountLine(
        product.id,
        product.name,
        product.stock + 20,
        upTo != null && index >= upTo
            ? null
            : product.stock + 20 + (differences[product.name] ?? 0),
      ),
  ];
  shop
    ..productCounts.value = [
      ProductCount(
        number: 14,
        title: 'جرد المشروبات',
        time: at(0, 7, 40),
        lines: [
          for (final line in counted('drinks', const {}, upTo: 3))
            CountLine(
              line.productId,
              line.name,
              line.recorded - 20,
              line.counted == null ? null : line.counted! - 20,
            ),
        ],
        approved: false,
      ),
      ProductCount(
        number: 13,
        title: 'جرد الأغذية',
        time: at(1, 21),
        lines: counted('food', const {'أرز 1 كغ': -2, 'طحين 1 كغ': 1}),
      ),
      ProductCount(
        number: 12,
        title: 'جرد الألبان',
        time: at(2, 21),
        lines: counted('dairy', const {}),
      ),
      ProductCount(
        number: 11,
        title: 'جرد المنظفات',
        time: at(10, 21),
        lines: counted('cleaning', const {}),
      ),
    ]
    ..backups.value = [
      Backup(time: at(0, 3), megabytes: 8.4, automatic: true),
      Backup(time: at(1, 3), megabytes: 8.2, automatic: true),
      Backup(time: at(2, 18, 30), megabytes: 8.1),
      Backup(time: at(2, 3), megabytes: 0, automatic: true, failed: true),
    ];
}

/// Category, name, price, cost, stock and minimum.
const _products = <(String, String, num, num, num, num)>[
  ('dairy', 'حليب كامل الدسم', 35, 28, 24, 5),
  ('food', 'أرز 1 كغ', 55, 45, 2, 10),
  ('food', 'زيت نباتي', 90, 72, 18, 6),
  ('food', 'سكر أبيض 1 كغ', 42, 36, -2, 10),
  ('food', 'معكرونة 500 غ', 25, 19, 12, 5),
  ('food', 'عدس أحمر 1 كغ', 48, 39, 22, 5),
  ('food', 'طحين 1 كغ', 32, 24, 52, 5),
  ('food', 'برغل ناعم 1 كغ', 29, 23, 15, 5),
  ('food', 'ملح طعام', 8, 5, 45, 5),
  ('food', 'حمص حب 1 كغ', 45, 36, 8, 5),
  ('food', 'فاصولياء بيضاء', 64, 52, 11, 5),
  ('drinks', 'مياه معدنية', 8, 6, 36, 12),
  ('drinks', 'شاي أسود', 48, 39, 2, 8),
  ('drinks', 'قهوة عربية', 65, 54, 5, 8),
  ('drinks', 'عصير برتقال', 60, 50, 14, 5),
  ('drinks', 'عصير تفاح', 60, 50, 16, 5),
  ('drinks', 'مشروب غازي', 15, 10, 40, 5),
  ('drinks', 'متة 250 غ', 38, 28, 21, 5),
  ('drinks', 'حليب بالشوكولا', 18, 13, 20, 5),
  ('dairy', 'حليب خالي الدسم', 40, 32, 16, 5),
  ('dairy', 'لبن زبادي', 12, 9, 3, 10),
  ('dairy', 'لبنة 500 غ', 45, 36, 9, 5),
  ('dairy', 'جبنة بيضاء', 70, 56, 7, 5),
  ('dairy', 'جبنة قشقوان', 95, 65, 11, 5),
  ('dairy', 'زبدة 200 غ', 55, 44, 0, 5),
  ('dairy', 'قشطة', 22, 16, 18, 5),
  ('sweets', 'بسكويت بالشوكولا', 12, 9, 3, 8),
  ('sweets', 'بسكويت سادة', 10, 7, 64, 5),
  ('sweets', 'شوكولا بالحليب', 25, 18, 58, 5),
  ('sweets', 'ويفر بالبندق', 8, 5, 45, 5),
  ('sweets', 'علكة بالنعناع', 5, 3, 60, 5),
  ('sweets', 'حلاوة طحينية', 58, 47, 6, 5),
  ('sweets', 'راحة بالفستق', 42, 33, 0, 5),
  ('sweets', 'كيك محشو', 7, 5, 38, 5),
  ('cleaning', 'مسحوق غسيل', 85, 70, 4, 6),
  ('cleaning', 'سائل جلي', 32, 25, 19, 5),
  ('cleaning', 'معقم أرضيات', 46, 38, 37, 5),
  ('cleaning', 'كلور 1 لتر', 20, 15, 25, 5),
  ('cleaning', 'منظف زجاج', 28, 22, 33, 5),
  ('cleaning', 'إسفنج جلي', 6, 4, 120, 5),
  ('cleaning', 'أكياس نفايات', 18, 14, 62, 5),
  ('produce', 'بندورة 1 كغ', 14, 10, 40, 5),
  ('produce', 'خيار 1 كغ', 12, 9, 18, 5),
  ('produce', 'بطاطا 1 كغ', 10, 7, 60, 5),
  ('produce', 'بصل 1 كغ', 9, 6, 35, 5),
  ('produce', 'تفاح 1 كغ', 25, 19, 13, 5),
  ('produce', 'موز 1 كغ', 30, 23, 4, 5),
  ('produce', 'ليمون 1 كغ', 20, 15, 0, 5),
  ('frozen', 'دجاج مجمد', 120, 96, 9, 5),
  ('frozen', 'بازلاء مجمدة', 35, 27, 15, 5),
  ('frozen', 'بطاطا مقلية', 48, 37, 11, 5),
  ('frozen', 'سمك فيليه', 140, 112, 9, 5),
  ('frozen', 'برغر لحم', 90, 71, 7, 5),
  ('frozen', 'خضار مشكلة', 38, 29, 14, 5),
  ('personalCare', 'مناديل ورقية', 16, 11, 0, 5),
  ('personalCare', 'شامبو 400 مل', 62, 45, 12, 5),
  ('personalCare', 'صابون يدين', 14, 9, 30, 5),
  ('personalCare', 'معجون أسنان', 28, 21, 17, 5),
  ('personalCare', 'فرشاة أسنان', 15, 10, 26, 5),
  ('personalCare', 'مزيل عرق', 44, 34, 16, 5),
];
