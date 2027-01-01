import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// أرشفة المدين (90.108).
class ArchiveDebtorScreen extends StatelessWidget {
  const ArchiveDebtorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final debtor = context.shop.debtor;
    final owes = debtor.balance != 0;
    return AppPage(
      title: 'أرشفة المدين',
      action: AppButton.danger(
        'تأكيد الأرشفة',
        enabled: !owes && !debtor.archived,
        onTap: () {
          shop.updateDebtor(debtor.copyWith(archived: true));
          showNote(context, 'أُرشف ${debtor.name}');
          context.go('/debts/archived');
        },
      ),
      children: [
        ListRow(
          RowData(debtor.name, value: pounds(debtor.balance)),
          height: 54,
        ),
        const Gap(10),
        InfoNote(
          owes
              ? 'على المدين رصيد مستحق. سدّد الرصيد أو أعفِه قبل الأرشفة.'
              : 'تحتفظ الأرشفة بجميع الحركات المالية والفواتير، دون حذف السجل.',
          tone: Tone.caution,
          minHeight: 66,
        ),
      ],
    );
  }
}
