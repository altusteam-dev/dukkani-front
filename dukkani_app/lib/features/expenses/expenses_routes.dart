import 'package:flutter/widgets.dart';

import 'screens/add_expense_category_screen.dart';
import 'screens/cancel_expense_screen.dart';
import 'screens/edit_expense_category_screen.dart';
import 'screens/edit_expense_screen.dart';
import 'screens/expense_categories_screen.dart';
import 'screens/expense_details_screen.dart';
import 'screens/add_expense_screen.dart';
import 'screens/expenses_screen.dart';
import 'screens/expenses_filter_screen.dart';

final Map<String, WidgetBuilder> expensesRoutes = {
  '/expenses': (_) => const ExpensesScreen(),
  '/expenses/personal': (_) => const ExpensesScreen(personal: true),
  '/expenses/filter': (_) => const ExpensesFilterScreen(),
  '/expenses/cancel': (_) => const CancelExpenseScreen(),
  '/expenses/categories': (_) => const ExpenseCategoriesScreen(),
  '/expenses/personal-categories': (_) =>
      const ExpenseCategoriesScreen(personal: true),
  '/expenses/add': (_) => const AddExpenseScreen(),
  '/expenses/add-personal': (_) => const AddExpenseScreen(personal: true),
  '/expenses/categories/add': (_) => const AddExpenseCategoryScreen(),
  '/expenses/details': (_) => const ExpenseDetailsScreen(),
  '/expenses/edit': (_) => const EditExpenseScreen(),
  '/expenses/categories/edit': (_) => const EditExpenseCategoryScreen(),
};
