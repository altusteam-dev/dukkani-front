import 'package:material_ui/material_ui.dart';

import '../../core/widgets/kit.dart';
import '../../data/shop.dart';

/// New lines and discount for a sale, on their way to be reviewed.
class SaleCorrection {
  const SaleCorrection(this.sale, this.lines, this.discount);

  final Sale sale;
  final List<Line> lines;
  final num discount;

  num get total => lines.total - discount;
}

/// Opens the correction of the open sale, or what stands in its way.
void editSale(BuildContext context) {
  final sale = shop.sale;
  if (sale.cancelled) {
    return showNote(
      context,
      'الفاتورة ملغاة ولا يمكن تعديلها',
      tone: Tone.caution,
    );
  }
  context.go(
    shop.returnsOfSale(sale).isEmpty ? '/sales/edit' : '/sales/edit-blocked',
  );
}
