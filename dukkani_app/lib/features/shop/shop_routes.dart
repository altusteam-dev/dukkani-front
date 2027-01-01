import 'package:flutter/widgets.dart';

import 'screens/edit_shop_screen.dart';
import 'screens/invoice_design_screen.dart';
import 'screens/shop_details_screen.dart';

final Map<String, WidgetBuilder> shopRoutes = {
  '/shop': (_) => const ShopDetailsScreen(),
  '/shop/invoice-design': (_) => const InvoiceDesignScreen(),
  '/shop/edit': (_) => const EditShopScreen(),
};
