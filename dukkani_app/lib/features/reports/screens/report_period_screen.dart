import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// الفترة الزمنية (08.13). Sets the period of every report and log.
class ReportPeriodScreen extends StatefulWidget {
  const ReportPeriodScreen({super.key});

  @override
  State<ReportPeriodScreen> createState() => _ReportPeriodScreenState();
}

class _ReportPeriodScreenState extends State<ReportPeriodScreen> with Inputs {
  Period _period = shop.period;

  void _pick(String name) {
    setState(() => _period = Period.named(name));
    input('from').text = _period.from.numeric;
    input('to').text = _period.to.numeric;
  }

  void _show() {
    final from = dateIn(text('from')) ?? _period.from;
    final to = dateIn(text('to')) ?? _period.to;
    final same = from == dayOf(_period.from) && to == dayOf(_period.to);
    shop.reportPeriod.value = same
        ? _period
        : to.isBefore(from)
        ? Period('فترة مخصصة', to, from)
        : Period('فترة مخصصة', from, to);
    context.back();
  }

  @override
  Widget build(BuildContext context) => AppPage(
    title: 'الفترة الزمنية',
    action: AppButton('عرض التقرير', onTap: _show),
    children: [
      for (final name in Period.names) ...[
        ListRow(
          RowData(name),
          selected: name == _period.label,
          onTap: () => _pick(name),
        ),
        const Gap(8),
      ],
      const SectionTitle('فترة مخصصة', line: 34, bold: true),
      const Gap(6),
      AppField.picker(
        label: 'من تاريخ',
        controller: input('from', _period.from.numeric),
        isDate: true,
      ),
      const Gap(12),
      AppField.picker(
        label: 'إلى تاريخ',
        controller: input('to', _period.to.numeric),
        isDate: true,
      ),
    ],
  );
}
