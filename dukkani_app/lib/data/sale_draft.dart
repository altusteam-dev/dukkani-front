import 'models.dart';

/// How much of the invoice is paid now.
enum SaleType { paid, partial, debt }

/// The sale being made. Scanning, picking by hand, the review and the payment
/// all work on it.
class SaleDraft {
  const SaleDraft({
    this.lines = const [],
    this.discount = 0,
    this.percent = false,
    this.tip = 0,
    this.debtorId,
  });

  /// In the order the products were added.
  final List<Line> lines;

  /// An amount of pounds, or a share of the total when [percent] is on.
  final num discount;
  final bool percent;
  final num tip;
  final String? debtorId;

  bool get isEmpty => lines.isEmpty;
  num get subtotal => lines.total;
  num get discountValue {
    final value = percent ? (subtotal * discount).round() / 100 : discount;
    return value > subtotal ? subtotal : value;
  }

  num get total => subtotal - discountValue;
  num get pieces => lines.pieces;

  /// 3 قطع · صنفان
  String get countLabel => '$piecesLabel · $kindsLabel';
  String get piecesLabel => counted(pieces, 'قطعة', 'قطع');
  String get kindsLabel => switch (lines.length) {
    1 => 'صنف واحد',
    2 => 'صنفان',
    final count => counted(count, 'صنف', 'أصناف'),
  };

  num quantityOf(String productId) =>
      lines.where((l) => l.productId == productId).pieces;

  /// With [quantity] of [product]. None of it takes the line out.
  SaleDraft put(Product product, num quantity, {num? price}) {
    final old = lines.where((l) => l.productId == product.id).firstOrNull;
    if (quantity <= 0) {
      return copyWith(lines: [...lines.where((l) => l != old)]);
    }
    final line = (old ?? Line(product.id, product.name, 0, product.price))
        .copyWith(quantity: quantity, price: price);
    return copyWith(
      lines: [
        for (final item in lines) item == old ? line : item,
        if (old == null) line,
      ],
    );
  }

  /// One more of [product], which becomes the latest line.
  SaleDraft scan(Product product) {
    final next = put(product, quantityOf(product.id) + 1);
    bool latest(Line line) => line.productId == product.id;
    return next.copyWith(
      lines: [
        ...next.lines.where((l) => !latest(l)),
        ...next.lines.where(latest),
      ],
    );
  }

  /// With [line] in place of the one for the same product, or without it when
  /// [line] is null.
  SaleDraft edit(String productId, Line? line) => copyWith(
    lines: [
      for (final item in lines)
        if (item.productId != productId) item else ?line,
    ],
  );

  SaleDraft copyWith({
    List<Line>? lines,
    num? discount,
    bool? percent,
    num? tip,
    String? debtorId,
  }) => SaleDraft(
    lines: lines ?? this.lines,
    discount: discount ?? this.discount,
    percent: percent ?? this.percent,
    tip: tip ?? this.tip,
    debtorId: debtorId ?? this.debtorId,
  );
}
