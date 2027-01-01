import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// تعديل المصروف (09.27).
class EditExpenseScreen extends StatefulWidget {
  const EditExpenseScreen({super.key});

  @override
  State<EditExpenseScreen> createState() => _EditExpenseScreenState();
}

class _EditExpenseScreenState extends State<EditExpenseScreen> with Inputs {
  final Expense _expense = shop.expense;
  late bool _shamCash = _expense.account == Account.sham;
  late bool _ownMoney = _expense.ownMoney;

  void _save() {
    shop.updateExpense(
      _expense.copyWith(
        name: text('name'),
        category: text('category'),
        amount: number('amount'),
        time: text('date') == _expense.time.numeric
            ? _expense.time
            : momentIn(text('date')),
        account: _shamCash
            ? Account.sham
            : _expense.account == Account.sham
            ? Account.pounds
            : _expense.account,
        ownMoney: _ownMoney,
        note: has('notes') ? text('notes') : null,
      ),
    );
    showNote(context, 'حُفظ التصحيح');
    context.go('/expenses');
  }

  @override
  Widget build(BuildContext context) {
    input('amount', _expense.amount);
    input('name', _expense.name);
    return AppPage(
      title: 'تعديل المصروف',
      action: AppButton(
        'حفظ التصحيح',
        enabled: has('name') && number('amount') > 0,
        onTap: _save,
      ),
      children: [
        AppField(label: 'اسم المصروف', controller: input('name')),
        const Gap(12),
        AppField.picker(
          label: 'التصنيف',
          to: _expense.personal
              ? '/expenses/personal-categories'
              : '/expenses/categories',
          picks: true,
          controller: input('category', _expense.category),
        ),
        const Gap(12),
        ListRow(
          RowData('المبلغ السابق', value: pounds(_expense.amount)),
          height: 54,
        ),
        const Gap(12),
        AppField(
          label: 'المبلغ الصحيح',
          controller: input('amount'),
          number: true,
        ),
        const Gap(12),
        const FieldLabel('وسيلة الدفع', line: 28),
        const Gap(6),
        ChoiceGroup(
          const [Choice('نقد'), Choice('شام كاش')],
          selected: _shamCash ? 1 : 0,
          onChanged: (index) => setState(() => _shamCash = index == 1),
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
          controller: input('date', _expense.time.numeric),
          isDate: true,
        ),
        const Gap(12),
        AppField(
          label: 'ملاحظات التصحيح',
          hint: 'أدخل القيمة',
          height: 86,
          controller: input('notes'),
        ),
        const Gap(12),
        const InfoNote(
          'يعكس التصحيح أثر المصروف المتغير مرة واحدة.',
          minHeight: 64,
        ),
      ],
    );
  }
}
