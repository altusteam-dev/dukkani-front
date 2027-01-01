import 'package:flutter/widgets.dart';

import 'screens/about_dukkani_screen.dart';
import 'screens/app_update_screen.dart';
import 'screens/appearance_screen.dart';
import 'screens/barcode_settings_screen.dart';
import 'screens/currency_settings_screen.dart';
import 'screens/notification_settings_screen.dart';
import 'screens/rate_unavailable_screen.dart';
import 'screens/sale_settings_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/stock_settings_screen.dart';
import 'screens/support_screen.dart';
import 'screens/work_day_settings_screen.dart';
import 'widgets/exchange_rate_sheet.dart';

final Map<String, WidgetBuilder> settingsRoutes = {
  '/settings': (_) => const SettingsScreen(),
  '/settings/sale': (_) => const SaleSettingsScreen(),
  '/settings/barcode': (_) => const BarcodeSettingsScreen(),
  '/settings/currencies': (_) => const CurrencySettingsScreen(),
  '/settings/manual-rate': (_) => const CurrencySettingsScreen(manual: true),
  '/settings/stock': (_) => const StockSettingsScreen(),
  '/settings/work-day': (_) => const WorkDaySettingsScreen(),
  '/settings/appearance': (_) => const AppearanceScreen(),
  '/settings/notifications': (_) => const NotificationSettingsScreen(),
  '/settings/update': (_) => const AppUpdateScreen(),
  '/settings/about': (_) => const AboutDukkaniScreen(),
  '/settings/support': (_) => const SupportScreen(),
  '/settings/rate-unavailable': (_) => const RateUnavailableScreen(),
};

final Map<String, WidgetBuilder> settingsSheets = {
  '/settings/exchange-rate': (_) => const ExchangeRateSheet(),
  '/settings/exchange-rate-manual': (_) =>
      const ExchangeRateSheet(manual: true),
};
