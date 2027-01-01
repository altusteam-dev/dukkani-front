import '../../data/shop.dart';
import '../products/data/category_store.dart';

/// What is being returned from one sale or purchase.
class ReturnDraft {
  ReturnDraft.sale(Sale sale)
    : source = sale,
      number = sale.number,
      customer = sale.title,
      total = sale.total,
      time = sale.time,
      // A discount on the whole sale lowers what each piece gives back.
      lines = _left(
        sale.lines,
        shop.returnsOfSale(sale),
        sale.subtotal == 0 ? 1 : sale.total / sale.subtotal,
      );

  ReturnDraft.purchase(Purchase purchase)
    : source = purchase,
      number = purchase.number,
      customer = purchase.title,
      total = purchase.total,
      time = purchase.time,
      lines = _left(purchase.lines, shop.returnsOfPurchase(purchase), 1);

  /// The [Sale] or [Purchase].
  final Object source;
  final int number;
  final String customer;
  final num total;
  final DateTime time;

  /// What can still come back, with the most of each.
  final List<Line> lines;

  /// What comes back, by product.
  final Map<String, Line> chosen = {};

  static List<Line> _left(
    List<Line> lines,
    Iterable<GoodsReturn> done,
    num share,
  ) => [
    for (final line in lines)
      if (shop.returnableOf(done, line) case final left when left > 0)
        line.copyWith(
          quantity: left,
          price: (line.price * share * 100).round() / 100,
        ),
  ];

  List<Line> get picked => chosen.values.toList();
  num get value => picked.total;
  Iterable<Line> get damaged => picked.where((line) => line.damaged);
  num get usablePieces => picked.pieces - damaged.pieces;

  void set(Line line) => line.quantity > 0
      ? chosen[line.productId] = line
      : chosen.remove(line.productId);

  void chooseAll() {
    for (final line in lines) {
      set(line.copyWith(damaged: chosen[line.productId]?.damaged));
    }
  }

  /// What the customer still owes for the sale, or the shop for the purchase.
  num get debt {
    switch (source) {
      case final Sale sale:
        final credited = shop
            .returnsOfSale(sale)
            .fold<num>(0, (sum, item) => sum + item.credit);
        final left = sale.debt - credited;
        final balance = shop.debtorNamed(sale.customer)?.balance ?? 0;
        return (left < balance ? left : balance).clamp(0, double.infinity);
      case final Purchase purchase:
        return purchase.due;
      default:
        return 0;
    }
  }

  /// The part of [value] that lowers [debt], before any money is given back.
  num get credit => value < debt ? value : debt;
  num get refund => value - credit;
}

/// Name of a return in the list, from what it holds: «مرتجع مشروبات».
String returnTitle(List<Line> lines) {
  final product = shop.productById(lines.firstOrNull?.productId ?? '');
  return product == null
      ? 'مرتجع منتجات'
      : 'مرتجع ${categoryStore.nameOf(product.categoryId)}';
}
