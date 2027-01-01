import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';

/// خيارات المدين (90.113).
class DebtorOptionsSheet extends StatelessWidget {
  const DebtorOptionsSheet({super.key});

  @override
  Widget build(BuildContext context) => AppSheet(
    minHeight: 350,
    title: 'خيارات المدين',
    children: [
      AppButton.card('تعديل بيانات المدين', to: '/debts/edit-debtor'),
      const Gap(12),
      AppButton.card('كشف الحساب', to: '/statement'),
      const Gap(12),
      AppButton.danger('أرشفة المدين', height: 48, to: '/debts/archive'),
    ],
  );
}
