import 'package:flutter/widgets.dart';

import 'flows/adjust_stock_flow.dart';
import 'flows/edit_price_flow.dart';
import 'screens/add_batch_screen.dart';
import 'screens/batch_details_screen.dart';
import 'screens/damaged_stock_screen.dart';
import 'screens/low_stock_screen.dart';
import 'screens/negative_stock_screen.dart';
import 'screens/out_of_stock_screen.dart';
import 'screens/price_history_screen.dart';
import 'screens/product_batches_screen.dart';
import 'screens/product_expiry_screen.dart';
import 'screens/stock_movement_screen.dart';
import 'screens/stock_movements_screen.dart';
import 'screens/supply_stock_screen.dart';
import 'screens/temporary_cost_screen.dart';

final Map<String, WidgetBuilder> stockRoutes = {
  '/stock/supply': (_) => const SupplyStockScreen(),
  '/stock/movements': (_) => const StockMovementsScreen(),
  '/stock/prices': (_) => const PriceHistoryScreen(),
  '/stock/adjust': (_) => const AdjustStockFlow(),
  '/stock/adjust-review': (_) => const AdjustStockFlow(step: 1),
  '/stock/damaged': (_) => const DamagedStockScreen(),
  '/stock/negative': (_) => const NegativeStockScreen(),
  '/stock/temporary-cost': (_) => const TemporaryCostScreen(),
  '/stock/movement': (_) => const StockMovementScreen(),
  '/stock/price': (_) => const EditPriceFlow(),
  '/stock/price-review': (_) => const EditPriceFlow(step: 1),
  '/stock/low': (_) => const LowStockScreen(),
  '/stock/out': (_) => const OutOfStockScreen(),
  '/stock/batches': (_) => const ProductBatchesScreen(),
  '/stock/expiry': (_) => const ProductExpiryScreen(),
  '/stock/batches/add': (_) => const AddBatchScreen(),
  '/stock/batches/details': (_) => const BatchDetailsScreen(),
};
