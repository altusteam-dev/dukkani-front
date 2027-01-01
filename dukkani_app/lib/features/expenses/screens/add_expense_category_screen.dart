import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// تصنيف مصروف جديد (09.25).
class AddExpenseCategoryScreen extends StatefulWidget {
  const AddExpenseCategoryScreen({super.key});

  @override
  State<AddExpenseCategoryScreen> createState() =>
      _AddExpenseCategoryScreenState();
}

class _AddExpenseCategoryScreenState extends State<AddExpenseCategoryScreen>
    with Inputs {
  /// Opens on the kind of the list it was opened from.
  late bool _personal = ModalRoute.of(context)?.settings.arguments == true;

  @override
  Widget build(BuildContext context) {
    final kinds = shop.expenseKinds(personal: _personal);
    final name = input('name');
    final taken = kinds.value.contains(name.text.trim());
    return AppPage(
      title: 'تصنيف مصروف جديد',
      action: AppButton(
        'حفظ التصنيف',
        enabled: has('name') && !taken,
        onTap: () {
          kinds.value = [...kinds.value, text('name')];
          showNote(context, 'أضيف التصنيف');
          context.back();
        },
      ),
      children: [
        const FieldLabel('نوع التصنيف', line: 28),
        const Gap(6),
        ChoiceGroup(
          const [Choice('المحل'), Choice('شخصية')],
          selected: _personal ? 1 : 0,
          onChanged: (index) => setState(() => _personal = index == 1),
        ),
        const Gap(12),
        AppField(label: 'اسم التصنيف *', hint: 'أدخل القيمة', controller: name),
        const Gap(12),
        InfoNote(
          taken
              ? 'يوجد تصنيف بهذا الاسم.'
              : 'تبقى تصنيفات المصروفات الشخصية منفصلة عن تصنيفات المحل.',
          tone: taken ? Tone.caution : Tone.neutral,
          minHeight: 64,
        ),
      ],
    );
  }
}
