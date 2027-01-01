import '../../data/shop.dart';

/// What the list of expenses leaves out.
class ExpenseFilter {
  const ExpenseFilter({
    this.category = allCategories,
    this.method = 0,
    this.kind = 0,
  });

  static const allCategories = 'كل التصنيفات';
  static const none = ExpenseFilter();

  final String category;

  /// الكل, نقد or شام كاش.
  final int method;

  /// الكل, محل or شخصي.
  final int kind;

  bool get isOn => category != allCategories || method != 0;

  bool shows(Expense expense) =>
      (category == allCategories || expense.category == category) &&
      (method == 0 || (expense.account == Account.sham) == (method == 2));
}

/// A category whose screen is open.
class ExpenseKind {
  const ExpenseKind(this.name, {required this.personal});

  final String name;
  final bool personal;
}
