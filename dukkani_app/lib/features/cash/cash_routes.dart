import 'package:flutter/widgets.dart';

import 'screens/cancel_cash_movement_screen.dart';
import 'screens/cash_movement_screen.dart';
import 'screens/cash_movements_screen.dart';
import 'screens/cash_screen.dart';
import 'screens/conversions_screen.dart';
import 'screens/convert_currency_screen.dart';
import 'screens/correct_cash_movement_screen.dart';
import 'screens/deposit_screen.dart';
import 'screens/opening_balances_screen.dart';
import 'screens/withdraw_screen.dart';

final Map<String, WidgetBuilder> cashRoutes = {
  '/cash': (_) => const CashScreen(),
  '/cash/movements': (_) => const CashMovementsScreen(),
  '/cash/deposit': (_) => const DepositScreen(),
  '/cash/withdraw': (_) => const WithdrawScreen(),
  '/cash/convert': (_) => const ConvertCurrencyScreen(),
  '/cash/conversions': (_) => const ConversionsScreen(),
  '/cash/opening': (_) => const OpeningBalancesScreen(),
  '/cash/correct': (_) => const CorrectCashMovementScreen(),
  '/cash/cancel': (_) => const CancelCashMovementScreen(),
  '/cash/movement': (_) => const CashMovementScreen(),
};
