import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// فترة كشف الحساب (90.115). Opens with the current [Period] and closes with
/// the new one, or with true for the whole history.
class StatementPeriodScreen extends StatefulWidget {
  const StatementPeriodScreen({super.key});

  @override
  State<StatementPeriodScreen> createState() => _StatementPeriodScreenState();
}

class _StatementPeriodScreenState extends State<StatementPeriodScreen>
    with Inputs {
  late final Period _opened = switch (ModalRoute.of(context)
      ?.settings
      .arguments) {
    final Period period => period,
    _ => Period('', DateTime(now().year, now().month), now()),
  };

  @override
  Widget build(BuildContext context) {
    final from = input('from', _opened.from.numeric);
    final to = input('to', _opened.to.numeric);
    return AppPage(
      title: 'فترة كشف الحساب',
      action: AppButton(
        'عرض الكشف',
        onTap: () {
          final start = dateIn(from.text) ?? _opened.from;
          final end = dateIn(to.text) ?? _opened.to;
          Navigator.of(context).pop<Object?>(
            end.isBefore(start)
                ? Period('فترة محددة', end, start)
                : Period('فترة محددة', start, end),
          );
        },
      ),
      children: [
        AppField.picker(label: 'من تاريخ', controller: from, isDate: true),
        const Gap(12),
        AppField.picker(label: 'إلى تاريخ', controller: to, isDate: true),
        const Gap(12),
        AppButton.card(
          'كل الحركات',
          onTap: () => Navigator.of(context).pop<Object?>(true),
        ),
      ],
    );
  }
}
