import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// المدينون المؤرشفون (90.109).
class ArchivedDebtorsScreen extends StatefulWidget {
  const ArchivedDebtorsScreen({super.key});

  @override
  State<ArchivedDebtorsScreen> createState() => _ArchivedDebtorsScreenState();
}

class _ArchivedDebtorsScreenState extends State<ArchivedDebtorsScreen>
    with Inputs {
  String? _chosenId;

  @override
  Widget build(BuildContext context) {
    final search = input('search');
    final debtors = [
      for (final debtor in context.shop.debtors.value)
        if (debtor.archived && found(search.text, [debtor.name, debtor.phone]))
          debtor,
    ];
    final chosen =
        debtors.where((d) => d.id == _chosenId).firstOrNull ??
        debtors.firstOrNull;
    return AppPage(
      title: 'المدينون المؤرشفون',
      children: [
        SearchField('ابحث عن مدين', controller: search),
        const Gap(12),
        if (debtors.isEmpty)
          const BodyText('لا يوجد مدينون مؤرشفون', center: true, line: 48),
        for (final debtor in debtors) ...[
          ListRow(
            RowData(
              debtor.name,
              subtitle: 'مؤرشف',
              value: pounds(debtor.balance),
            ),
            height: 72,
            selected: debtors.length > 1 && debtor == chosen,
            onTap: () => setState(() => _chosenId = debtor.id),
          ),
          const Gap(10),
        ],
        if (chosen != null)
          AppButton.card(
            'استعادة المدين',
            onTap: () {
              shop.updateDebtor(chosen.copyWith(archived: false));
              showNote(context, 'استُعيد ${chosen.name}');
              context.go('/debts');
            },
          ),
      ],
    );
  }
}
