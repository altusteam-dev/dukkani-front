import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';
import '../expense_filter.dart';

/// تعديل تصنيف المصروف (09.28).
class EditExpenseCategoryScreen extends StatefulWidget {
  const EditExpenseCategoryScreen({super.key});

  @override
  State<EditExpenseCategoryScreen> createState() =>
      _EditExpenseCategoryScreenState();
}

class _EditExpenseCategoryScreenState extends State<EditExpenseCategoryScreen>
    with Inputs {
  final ExpenseKind _kind =
      shop.opened<ExpenseKind>() ??
      ExpenseKind(shop.shopExpenseKinds.value.last, personal: false);
  late bool _personal = _kind.personal;

  void _save() {
    final name = text('name');
    final from = shop.expenseKinds(personal: _kind.personal);
    final to = shop.expenseKinds(personal: _personal);
    if (from == to) {
      from.value = [for (final k in from.value) k == _kind.name ? name : k];
    } else {
      from.value = [
        for (final k in from.value)
          if (k != _kind.name) k,
      ];
      to.value = [...to.value, name];
    }
    showNote(context, 'حُفظ التصنيف');
    context.back();
  }

  @override
  Widget build(BuildContext context) => AppPage(
    title: 'تعديل تصنيف المصروف',
    action: AppButton('حفظ التصنيف', enabled: has('name'), onTap: _save),
    children: [
      AppField(label: 'اسم التصنيف', controller: input('name', _kind.name)),
      const Gap(12),
      const FieldLabel('نوع التصنيف', line: 28),
      const Gap(6),
      ChoiceGroup(
        const [Choice('المحل'), Choice('شخصي')],
        gap: 8,
        selected: _personal ? 1 : 0,
        onChanged: (index) => setState(() => _personal = index == 1),
      ),
      const Gap(12),
      const InfoNote('تبقى سجلات المصروفات السابقة محفوظة.', minHeight: 60),
    ],
  );

  @override
  void initState() {
    super.initState();
    input('name', _kind.name);
  }
}
