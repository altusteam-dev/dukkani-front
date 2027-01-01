import 'package:flutter/widgets.dart';

import 'screens/add_products_screen.dart';
import 'screens/manual_sale_filled_screen.dart';
import 'screens/manual_sale_screen.dart';

final Map<String, WidgetBuilder> manualSaleRoutes = {
  '/sale/manual-filled': (_) => const ManualSaleFilledScreen(),
  '/sale/add-products': (_) => const AddProductsScreen(),
  '/sale/manual': (_) => const ManualSaleScreen(),
};
