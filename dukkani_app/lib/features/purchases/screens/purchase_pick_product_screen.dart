import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../widgets/purchase_product_list.dart';

/// اختيار المنتج (05.13), to change the product of a purchase line. Closes
/// with it. While adding, the same list is a step of the purchase.
class PurchasePickProductScreen extends StatelessWidget {
  const PurchasePickProductScreen({super.key});

  @override
  Widget build(BuildContext context) => AppPage(
    title: 'اختيار منتج',
    titleSize: 26,
    children: [
      PurchaseProductList(
        onPick: (product) => Navigator.of(context).pop<Object?>(product),
      ),
    ],
  );
}
