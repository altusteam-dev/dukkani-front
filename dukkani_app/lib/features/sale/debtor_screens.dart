import 'package:material_ui/material_ui.dart';

import '../../core/widgets/kit.dart';
import '../../data/shop.dart';

/// 90.50 | اختيار مدين. Closes with the chosen [DebtorData].
class PickDebtorScreen extends StatefulWidget {
  const PickDebtorScreen({super.key});

  @override
  State<PickDebtorScreen> createState() => _PickDebtorScreenState();
}

class _PickDebtorScreenState extends State<PickDebtorScreen> {
  String _query = '';

  /// A debtor saved there is the chosen one.
  Future<void> _add() async {
    final navigator = Navigator.of(context);
    final added = await navigator.pushNamed<Object?>('/sale/debtor/new');
    if (added != null && mounted) navigator.pop<Object?>(added);
  }

  @override
  Widget build(BuildContext context) {
    final debtors = [
      for (final debtor in context.shop.activeDebtors)
        if (found(_query, [debtor.name, debtor.phone])) debtor,
    ];
    return AppPage(
      title: 'اختيار مدين',
      children: [
        SearchField(
          'ابحث عن اسم المدين',
          onChanged: (text) => setState(() => _query = text),
        ),
        const Gap(12),
        AppButton('إضافة مدين جديد', height: 48, onTap: _add),
        const Gap(12),
        if (debtors.isEmpty)
          const BodyText('لا توجد نتائج مطابقة', center: true, line: 48),
        for (final debtor in debtors) ...[
          ListRow(
            RowData(debtor.name, value: pounds(debtor.balance)),
            height: 54,
            onTap: () => Navigator.of(context).pop<Object?>(debtor),
          ),
          const Gap(10),
        ],
      ],
    );
  }
}

/// 90.58 | إضافة مدين. Closes with the new [DebtorData].
class NewDebtorScreen extends StatefulWidget {
  const NewDebtorScreen({super.key});

  @override
  State<NewDebtorScreen> createState() => _NewDebtorScreenState();
}

class _NewDebtorScreenState extends State<NewDebtorScreen> with Inputs {
  void _save() {
    final debtor = DebtorData(
      id: shop.newId(),
      name: text('name'),
      phone: text('phone'),
      address: text('address'),
      notes: text('notes'),
    );
    shop.addDebtor(debtor);
    Navigator.of(context).pop<Object?>(debtor);
  }

  @override
  Widget build(BuildContext context) => AppPage(
    title: 'إضافة مدين',
    action: AppButton('حفظ واختيار المدين', enabled: has('name'), onTap: _save),
    children: [
      AppField(
        label: 'اسم المدين *',
        hint: 'أدخل القيمة',
        controller: input('name'),
      ),
      const Gap(12),
      AppField(
        label: 'رقم الهاتف',
        hint: 'أدخل القيمة',
        number: true,
        controller: input('phone'),
      ),
      const Gap(12),
      AppField(
        label: 'العنوان',
        hint: 'أدخل القيمة',
        controller: input('address'),
      ),
      const Gap(12),
      AppField(
        label: 'ملاحظات',
        hint: 'أدخل القيمة',
        height: 82,
        controller: input('notes'),
      ),
      const Gap(12),
      const InfoNote(
        'تبقى مسودة الفاتورة محفوظة أثناء إضافة المدين.',
        minHeight: 66,
      ),
    ],
  );
}
