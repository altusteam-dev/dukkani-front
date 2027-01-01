import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../movement_filter.dart';

/// تصفية الحركات (90.107). Opens with a [MovementFilter] and closes with the
/// new one.
class DebtMovementsFilterScreen extends StatefulWidget {
  const DebtMovementsFilterScreen({super.key});

  @override
  State<DebtMovementsFilterScreen> createState() =>
      _DebtMovementsFilterScreenState();
}

class _DebtMovementsFilterScreenState extends State<DebtMovementsFilterScreen>
    with Inputs {
  late final MovementFilter _opened = switch (ModalRoute.of(context)
      ?.settings
      .arguments) {
    final MovementFilter filter => filter,
    _ => MovementFilter.all,
  };

  @override
  Widget build(BuildContext context) {
    final period = input('period', _opened.period);
    final type = input('type', _opened.type);
    return AppPage(
      title: 'تصفية الحركات',
      action: AppButton(
        'عرض النتائج',
        onTap: () =>
            Navigator.of(context)
                .pop<Object?>(MovementFilter(period.text, type.text)),
      ),
      children: [
        AppField.picker(
          label: 'الفترة',
          options: FieldOptions.debtPeriods,
          controller: period,
        ),
        const Gap(12),
        AppField.picker(
          label: 'نوع الحركة',
          options: FieldOptions.debtMovements,
          controller: type,
        ),
        const Gap(12),
        for (final kind in FieldOptions.debtMovements.skip(1)) ...[
          ListRow(
            RowData(kind),
            height: 54,
            selected: kind == type.text,
            onTap: () => type.text = kind == type.text
                ? FieldOptions.debtMovements.first
                : kind,
          ),
          const Gap(10),
        ],
      ],
    );
  }
}
