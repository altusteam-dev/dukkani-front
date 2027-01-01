import 'package:material_ui/material_ui.dart';

import '../../core/widgets/kit.dart';
import '../../data/shop.dart';

/// New lines for a purchase, on their way to be reviewed.
class PurchaseCorrection {
  const PurchaseCorrection(this.purchase, this.lines);

  final Purchase purchase;
  final List<Line> lines;
}

/// Whether [purchase] can change. Says why when it cannot.
bool canChange(BuildContext context, Purchase purchase) {
  final reason = purchase.cancelled
      ? 'الفاتورة ملغاة'
      : shop.returnsOfPurchase(purchase).isNotEmpty
      ? 'عالج المرتجعات المرتبطة بالفاتورة أولاً'
      : null;
  if (reason != null) showNote(context, reason, tone: Tone.caution);
  return reason == null;
}

/// «20 قطعة × 50 = 1,000» as a row.
RowData purchaseRow(Line line) => RowData(
  line.name,
  subtitle: '${amountOf(line.quantity, line.unit)} × ${money(line.price)}',
  value: pounds(line.total),
);
