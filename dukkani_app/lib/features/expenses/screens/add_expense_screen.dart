import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';
import '../data/expense_scope.dart';

/// مصروف جديد: للمحل (09.23) أو شخصي (09.24) في صفحة واحدة.
class AddExpenseScreen extends StatefulWidget {
  const AddExpenseScreen({super.key, this.personal = false});

  /// Kind chosen at first.
  final bool personal;

  @override
  State<AddExpenseScreen> createState() => _AddExpenseScreenState();
}

class _AddExpenseScreenState extends State<AddExpenseScreen> with Inputs {
  late bool _personal = widget.personal;
  late bool _ownMoney = widget.personal;
  bool _dollars = false;
  bool _shamCash = false;

  /// Each kind has categories of its own.
  TextEditingController get _category => input(
    _personal ? 'personalCategory' : 'category',
    shop.expenseKinds(personal: _personal).value.firstOrNull,
  );

  void _save() {
    final account = _shamCash
        ? Account.sham
        : _dollars
        ? Account.dollars
        : Account.pounds;
    shop.addExpense(
      Expense(
        number: shop.nextExpense,
        personal: _personal,
        name: text('name'),
        category: _category.text,
        amount:
            number('amount') *
            (account == Account.dollars ? shop.rate.value.value : 1),
        time: momentIn(text('date')),
        account: account,
        ownMoney: _ownMoney,
        note: text('notes'),
      ),
    );
    personalExpenses.value = _personal;
    showNote(context, 'حُفظ المصروف');
    context.go('/expenses');
  }

  @override
  Widget build(BuildContext context) => AppPage(
    title: 'مصروف جديد',
    action: AppButton(
      'حفظ المصروف',
      enabled: has('name') && number('amount') > 0,
      onTap: _save,
    ),
    children: [
      const FieldLabel('نوع المصروف', line: 28),
      const Gap(6),
      ChoiceGroup(
        const [Choice('مصروف محل'), Choice('شخصي')],
        selected: _personal ? 1 : 0,
        onChanged: (index) => setState(() {
          _personal = index == 1;
          // A personal expense comes from personal money unless changed.
          _ownMoney = _personal;
        }),
      ),
      const Gap(12),
      AppField(
        label: 'اسم المصروف *',
        hint: 'أدخل القيمة',
        controller: input('name'),
      ),
      const Gap(12),
      AppField.picker(
        key: ValueKey(_personal),
        label: 'التصنيف',
        controller: _category,
        to: _personal
            ? '/expenses/personal-categories'
            : '/expenses/categories',
        picks: true,
      ),
      const Gap(12),
      AppField(
        label: 'المبلغ *',
        hint: '0',
        controller: input('amount'),
        number: true,
      ),
      const Gap(12),
      const FieldLabel('العملة', line: 28),
      const Gap(6),
      ChoiceGroup(
        const [Choice('ليرة سورية'), Choice('دولار')],
        selected: _dollars ? 1 : 0,
        onChanged: (index) => setState(() {
          _dollars = index == 1;
          // شام كاش holds pounds only.
          if (_dollars) _shamCash = false;
        }),
      ),
      const Gap(12),
      const FieldLabel('وسيلة الدفع', line: 28),
      const Gap(6),
      ChoiceGroup(
        const [Choice('نقد'), Choice('شام كاش')],
        selected: _shamCash ? 1 : 0,
        onChanged: (index) => setState(() {
          _shamCash = index == 1;
          if (_shamCash) _dollars = false;
        }),
      ),
      const Gap(12),
      const FieldLabel('مصدر الأموال', line: 28),
      const Gap(6),
      ChoiceGroup(
        const [Choice('مال المحل'), Choice('مال شخصي')],
        selected: _ownMoney ? 1 : 0,
        onChanged: (index) => setState(() => _ownMoney = index == 1),
      ),
      const Gap(12),
      AppField.picker(
        label: 'التاريخ',
        controller: input('date', now().numeric),
        isDate: true,
      ),
      const Gap(12),
      AppField(
        label: 'ملاحظات',
        hint: 'أدخل القيمة',
        height: 86,
        controller: input('notes'),
      ),
      const Gap(12),
      InPlace(
        value: _personal,
        child: InfoNote(
          _personal
              ? 'المصروف الشخصي لا يخصم من الربح التشغيلي.'
              : 'مصروف المحل يؤثر على صافي الربح التشغيلي.',
          minHeight: 64,
        ),
      ),
    ],
  );
}
