import 'package:material_ui/material_ui.dart';

import '../../core/widgets/kit.dart';
import '../../data/shop.dart';

/// New lines for a return, on their way to be reviewed.
class ReturnCorrection {
  const ReturnCorrection(this.item, this.lines);

  final GoodsReturn item;
  final List<Line> lines;
}

/// Opens the invoice that [item] came from.
VoidCallback? openOriginal(BuildContext context, GoodsReturn item) {
  final Object? invoice = item.kind == ReturnKind.purchase
      ? shop.purchases.value.where((p) => p.number == item.source).firstOrNull
      : shop.sales.value.where((s) => s.number == item.source).firstOrNull;
  if (invoice == null) return null;
  return () {
    shop.open(invoice);
    context.go(invoice is Purchase ? '/purchases/invoice' : '/sales/invoice');
  };
}
