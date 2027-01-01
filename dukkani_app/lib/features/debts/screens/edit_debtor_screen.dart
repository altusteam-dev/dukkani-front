import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';
import '../widgets/debtor_form.dart';

/// تعديل المدين (90.112).
class EditDebtorScreen extends StatelessWidget {
  const EditDebtorScreen({super.key});

  @override
  Widget build(BuildContext context) => DebtorForm(
    title: 'تعديل المدين',
    icon: AppIcons.userEdit,
    saveLabel: 'حفظ التعديلات',
    debtor: shop.debtor,
    onSave: (debtor) {
      shop.updateDebtor(debtor);
      showNote(context, 'حُفظت التعديلات');
      context.go('/debts/debtor');
    },
  );
}
