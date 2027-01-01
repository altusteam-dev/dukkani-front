import 'package:flutter/widgets.dart';

import 'screens/add_debt_sheet.dart';
import 'screens/add_debtor_screen.dart';
import 'screens/archive_debtor_screen.dart';
import 'screens/archived_debtors_screen.dart';
import 'screens/correct_debt_screen.dart';
import 'screens/correct_payment_screen.dart';
import 'screens/debt_movement_screen.dart';
import 'screens/debt_movements_filter_screen.dart';
import 'screens/debtor_options_sheet.dart';
import 'screens/debtor_screen.dart';
import 'screens/debts_screen.dart';
import 'screens/edit_debtor_screen.dart';
import 'screens/pay_debt_sheet.dart';
import 'screens/reverse_debt_screen.dart';
import 'screens/waive_debt_sheet.dart';

final Map<String, WidgetBuilder> debtsRoutes = {
  '/debts': (_) => const DebtsScreen(),
  '/debts/correct': (_) => const CorrectDebtScreen(),
  '/debts/correct-payment': (_) => const CorrectPaymentScreen(),
  '/debts/reverse': (_) => const ReverseDebtScreen(),
  '/debts/movement': (_) => const DebtMovementScreen(),
  '/debts/filter': (_) => const DebtMovementsFilterScreen(),
  '/debts/archive': (_) => const ArchiveDebtorScreen(),
  '/debts/archived': (_) => const ArchivedDebtorsScreen(),
  '/debts/add-debtor': (_) => const AddDebtorScreen(),
  '/debts/debtor': (_) => const DebtorScreen(),
  '/debts/edit-debtor': (_) => const EditDebtorScreen(),
};

final Map<String, WidgetBuilder> debtsSheets = {
  '/debts/add': (_) => const AddDebtSheet(),
  '/debts/pay': (_) => const PayDebtSheet(),
  '/debts/pay-usd': (_) => const PayDebtSheet(dollars: true),
  '/debts/waive': (_) => const WaiveDebtSheet(),
  '/debts/options': (_) => const DebtorOptionsSheet(),
};
