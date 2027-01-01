import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';
import '../expense_filter.dart';

/// تصنيفات المصروفات: المحل (09.21) والشخصية (09.22) في صفحة واحدة.
class ExpenseCategoriesScreen extends StatefulWidget {
  const ExpenseCategoriesScreen({super.key, this.personal = false});

  /// Opens on the personal categories.
  final bool personal;

  @override
  State<ExpenseCategoriesScreen> createState() =>
      _ExpenseCategoriesScreenState();
}

class _ExpenseCategoriesScreenState extends State<ExpenseCategoriesScreen> {
  late bool _personal = widget.personal;

  Widget _rows({required bool personal}) => RowList([
    for (final name in shop.expenseKinds(personal: personal).value)
      RowData(
        name,
        // An expense picks a category. Otherwise it opens to be changed.
        onTap: () {
          if (context.picksValue) return Navigator.of(context).pop(name);
          shop.open(ExpenseKind(name, personal: personal));
          context.go('/expenses/categories/edit');
        },
      ),
  ]);

  @override
  Widget build(BuildContext context) {
    context.shop;
    return AppPage(
      title: 'تصنيفات المصروفات',
      action: AppButton(
        'تصنيف جديد',
        onTap: () =>
            context.go('/expenses/categories/add', arguments: _personal),
      ),
      children: [
        // An expense picks from the categories of its own kind.
        if (context.picksValue)
          _rows(personal: widget.personal)
        else
          ChoiceView(
            const ['المحل', 'شخصية'],
            selected: _personal ? 1 : 0,
            onChanged: (index) => _personal = index == 1,
            builder: (index) => _rows(personal: index == 1),
          ),
      ],
    );
  }
}
