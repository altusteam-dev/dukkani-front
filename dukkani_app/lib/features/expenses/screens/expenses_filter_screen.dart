import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';
import '../expense_filter.dart';

/// تصفية المصروفات (09.19). Opens with an [ExpenseFilter] and closes with the
/// new one. The dates are the period of the whole app's logs.
class ExpensesFilterScreen extends StatefulWidget {
  const ExpensesFilterScreen({super.key});

  @override
  State<ExpensesFilterScreen> createState() => _ExpensesFilterScreenState();
}

class _ExpensesFilterScreenState extends State<ExpensesFilterScreen>
    with Inputs {
  late ExpenseFilter _filter = switch (ModalRoute.of(context)
      ?.settings
      .arguments) {
    final ExpenseFilter filter => filter,
    _ => ExpenseFilter.none,
  };
  final Period _period = shop.period;
  bool _reset = false;

  void _show() {
    final from = dateIn(text('from')) ?? _period.from;
    final to = dateIn(text('to')) ?? _period.to;
    if (from != dayOf(_period.from) || to != dayOf(_period.to)) {
      shop.reportPeriod.value = to.isBefore(from)
          ? Period('فترة مخصصة', to, from)
          : Period('فترة مخصصة', from, to);
    } else if (_reset) {
      shop.reportPeriod.value = null;
    }
    Navigator.of(context).pop<Object?>(
      ExpenseFilter(
        category: text('category'),
        method: _filter.method,
        kind: _filter.kind,
      ),
    );
  }

  void _clear() {
    final today = Period.today();
    input('from').text = today.from.numeric;
    input('to').text = today.to.numeric;
    input('category').text = ExpenseFilter.allCategories;
    setState(() {
      _filter = ExpenseFilter.none;
      _reset = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final kind = _filter.kind;
    return AppPage(
      title: 'تصفية المصروفات',
      action: AppButton('عرض النتائج', onTap: _show),
      children: [
        AppField.picker(
          label: 'من تاريخ',
          controller: input('from', _period.from.numeric),
          isDate: true,
        ),
        const Gap(12),
        AppField.picker(
          label: 'إلى تاريخ',
          controller: input('to', _period.to.numeric),
          isDate: true,
        ),
        const Gap(12),
        const FieldLabel('النوع', line: 28),
        const Gap(6),
        ChoiceGroup(
          const [Choice('الكل'), Choice('محل'), Choice('شخصي')],
          columns: 3,
          selected: kind,
          onChanged: (index) {
            input('category').text = ExpenseFilter.allCategories;
            setState(
              () =>
                  _filter = ExpenseFilter(kind: index, method: _filter.method),
            );
          },
        ),
        const Gap(12),
        // Each kind has categories of its own.
        AppField.picker(
          label: 'التصنيف',
          options: [
            ExpenseFilter.allCategories,
            if (kind != 2) ...shop.shopExpenseKinds.value,
            if (kind != 1) ...shop.ownExpenseKinds.value,
          ],
          controller: input('category', _filter.category),
        ),
        const Gap(12),
        const FieldLabel('الوسيلة', line: 28),
        const Gap(6),
        ChoiceGroup(
          const [Choice('الكل'), Choice('نقد'), Choice('شام كاش')],
          columns: 3,
          selected: _filter.method,
          onChanged: (index) => setState(
            () => _filter = ExpenseFilter(
              kind: kind,
              category: text('category'),
              method: index,
            ),
          ),
        ),
        const Gap(12),
        AppButton.card('إعادة ضبط الفلاتر', onTap: _clear),
      ],
    );
  }
}
