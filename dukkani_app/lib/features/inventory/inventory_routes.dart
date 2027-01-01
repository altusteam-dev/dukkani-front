import 'package:flutter/widgets.dart';

import 'flows/cash_count_flow.dart';
import 'flows/product_count_flow.dart';
import 'screens/cash_count_details_screen.dart';
import 'screens/cash_count_done_screen.dart';
import 'screens/cash_count_log_screen.dart';
import 'screens/correct_cash_count_screen.dart';
import 'screens/correct_product_count_screen.dart';
import 'screens/inventory_screen.dart';
import 'screens/pending_counts_screen.dart';
import 'screens/product_count_details_screen.dart';
import 'screens/product_count_done_screen.dart';
import 'screens/product_count_log_screen.dart';
import 'screens/product_count_quantity_screen.dart';
import 'screens/reopen_work_day_screen.dart';
import 'screens/work_day_screen.dart';
import 'screens/work_days_screen.dart';
import 'widgets/count_gate.dart';

final Map<String, WidgetBuilder> inventoryRoutes = {
  '/inventory': (_) => const InventoryScreen(),
  '/inventory/cash': (_) => const CountGate.cash(child: CashCountFlow()),
  '/inventory/cash-review': (_) =>
      const CountGate.cash(child: CashCountFlow(step: 1)),
  '/inventory/cash-done': (_) => const CashCountDoneScreen(),
  '/inventory/cash-log': (_) => const CashCountLogScreen(),
  '/inventory/products': (_) =>
      const CountGate.products(child: ProductCountFlow()),
  '/inventory/products-list': (_) =>
      const CountGate.products(child: ProductCountFlow(step: 1)),
  '/inventory/products-quantity': (_) => const ProductCountQuantityScreen(),
  '/inventory/products-review': (_) =>
      const CountGate.products(child: ProductCountFlow(step: 2)),
  '/inventory/pending': (_) =>
      const CountGate.products(child: PendingCountsScreen()),
  '/inventory/products-log': (_) => const ProductCountLogScreen(),
  '/inventory/work-days': (_) => const WorkDaysScreen(),
  '/inventory/cash-correct': (_) => const CorrectCashCountScreen(),
  '/inventory/products-done': (_) => const ProductCountDoneScreen(),
  '/inventory/reopen-day': (_) => const ReopenWorkDayScreen(),
  '/inventory/products-correct': (_) => const CorrectProductCountScreen(),
  '/inventory/cash-details': (_) => const CashCountDetailsScreen(),
  '/inventory/products-details': (_) => const ProductCountDetailsScreen(),
  '/inventory/work-day': (_) => const WorkDayScreen(),
};
