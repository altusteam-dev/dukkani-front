import 'package:material_ui/material_ui.dart';

import '../../products/models/product_filter.dart';
import '../widgets/shortage_page.dart';
import '../../../data/shop.dart';

/// منتجات نافدة (90.89).
class OutOfStockScreen extends StatelessWidget {
  const OutOfStockScreen({super.key});

  @override
  Widget build(BuildContext context) => ShortagePage(
    title: 'منتجات نافدة',
    summaryLabel: 'المنتجات النافدة',
    listTitle: 'المنتجات النافدة',
    products: context.shop.outProducts.toList(),
    levels: const [StockLevel.all, StockLevel.out, StockLevel.negative],
    accent: false,
  );
}
