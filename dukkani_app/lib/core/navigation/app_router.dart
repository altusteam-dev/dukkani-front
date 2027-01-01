import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/backup/backup_routes.dart';
import '../../features/cash/cash_routes.dart';
import '../../features/debts/debts_routes.dart';
import '../../features/expenses/expenses_routes.dart';
import '../../features/home/home_routes.dart';
import '../../features/inventory/inventory_routes.dart';
import '../../features/license/license_routes.dart';
import '../../features/manual_sale/manual_sale_routes.dart';
import '../../features/more/more_routes.dart';
import '../../features/notifications/notification_routes.dart';
import '../../features/onboarding/onboarding_routes.dart';
import '../../features/product_import/product_import_routes.dart';
import '../../features/products/products_routes.dart';
import '../../features/purchases/purchases_routes.dart';
import '../../features/reports/reports_routes.dart';
import '../../features/returns/returns_routes.dart';
import '../../features/sale/sale_routes.dart';
import '../../features/sales/sales_routes.dart';
import '../../features/settings/settings_routes.dart';
import '../../features/shop/shop_routes.dart';
import '../../features/statement/statement_routes.dart';
import '../../features/states/states_routes.dart';
import '../../features/stock/stock_routes.dart';
import '../widgets/app_page.dart';
import '../widgets/app_sheet.dart';
import 'app_navigation.dart';
import 'page_motion.dart';

/// All screens by path. Each feature owns its own map.
final Map<String, WidgetBuilder> appScreens = {
  ...salesRoutes,
  ...productsRoutes,
  ...stockRoutes,
  ...purchasesRoutes,
  ...returnsRoutes,
  ...debtsRoutes,
  ...reportsRoutes,
  ...settingsRoutes,
  ...moreRoutes,
  ...shopRoutes,
  ...cashRoutes,
  ...expensesRoutes,
  ...inventoryRoutes,
  ...backupRoutes,
  ...licenseRoutes,
  ...onboardingRoutes,
  ...statesRoutes,
  ...manualSaleRoutes,
  ...productImportRoutes,
  ...statementRoutes,
  ...homeRoutes,
  ...saleRoutes,
  ...notificationRoutes,
};

/// Bottom sheets by path, shown over the current screen.
final Map<String, WidgetBuilder> appSheets = {
  ...salesSheets,
  ...productsSheets,
  ...purchasesSheets,
  ...returnsSheets,
  ...debtsSheets,
  ...settingsSheets,
  ...statesSheets,
  ...saleSheets,
};

/// Screens that follow the splash or a progress screen.
const _fading = {
  '/setup',
  '/setup/welcome-back',
  '/setup/done',
  '/backup/restored',
};

Route<dynamic>? onGenerateAppRoute(RouteSettings settings) {
  final path = settings.name;
  final sheet = appSheets[path];
  if (sheet != null) {
    return AppSheetRoute<void>(settings: settings, builder: sheet);
  }
  final screen = appScreens[path];
  if (screen != null && tabPaths.containsValue(path)) {
    return FadePageRoute<void>(settings: settings, builder: screen);
  }
  if (screen != null && _fading.contains(path)) {
    return FadePageRoute<void>(
      settings: settings,
      builder: screen,
      duration: const Duration(milliseconds: 420),
    );
  }
  return MaterialPageRoute<void>(
    settings: settings,
    builder: screen ?? (_) => _MissingScreen(path ?? ''),
  );
}

/// Shown for a path without a screen, so a wrong link is easy to spot.
class _MissingScreen extends StatelessWidget {
  const _MissingScreen(this.path);

  final String path;

  @override
  Widget build(BuildContext context) =>
      AppPage(title: 'غير متوفرة', children: [Text(kDebugMode ? path : '')]);
}
