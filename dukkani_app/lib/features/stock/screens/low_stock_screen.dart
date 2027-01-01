import 'package:material_ui/material_ui.dart';

import '../../products/models/product_filter.dart';
import '../widgets/shortage_page.dart';
import '../../../data/shop.dart';

/// نواقص المحل (90.88).
class LowStockScreen extends StatelessWidget {
  const LowStockScreen({super.key});

  @override
  Widget build(BuildContext context) => ShortagePage(
    title: 'نواقص المحل',
    summaryLabel: 'إجمالي نواقص المحل',
    listTitle: 'قائمة النواقص',
    products: context.shop.lowProducts.toList(),
    levels: const [
      StockLevel.all,
      StockLevel.low,
      StockLevel.out,
      StockLevel.negative,
    ],
    accent: true,
  );
}
