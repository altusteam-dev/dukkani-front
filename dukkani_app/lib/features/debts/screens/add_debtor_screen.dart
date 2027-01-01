import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';
import '../widgets/debtor_form.dart';

/// إضافة مدين (90.110). Closes with the new [DebtorData].
class AddDebtorScreen extends StatelessWidget {
  const AddDebtorScreen({super.key});

  @override
  Widget build(BuildContext context) => DebtorForm(
    title: 'إضافة مدين',
    icon: AppIcons.userPlus,
    saveLabel: 'حفظ المدين',
    onSave: (debtor) {
      shop.addDebtor(debtor);
      showNote(context, 'أضيف ${debtor.name}');
      // Back to the debtors, or to the picker that asked for a new one.
      Navigator.of(context).pop<Object?>(debtor);
    },
  );
}
