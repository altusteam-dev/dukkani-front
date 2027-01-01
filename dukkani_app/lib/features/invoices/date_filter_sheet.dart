import 'package:material_ui/material_ui.dart';

import '../../core/widgets/kit.dart';
import '../../data/shop.dart';

const datePeriods = [
  'اليوم',
  'أمس',
  'آخر 7 أيام',
  'هذا الشهر',
  'كل التواريخ',
  'فترة مخصصة',
];

/// The days that one of [datePeriods] covers, other than the custom one.
Period listPeriod(String name) {
  final today = dayOf(now());
  DateTime before(int days) => today.subtract(Duration(days: days));
  return switch (datePeriods.indexOf(name)) {
    1 => Period(name, before(1), before(1)),
    2 => Period(name, before(6), today),
    3 => Period(name, DateTime(today.year, today.month), today),
    4 => Period(name, DateTime(2000), today),
    _ => Period(name, today, today),
  };
}

/// فلتر التاريخ (03.02 و05.02 و06.02).
/// Opens with the current [Period] as its argument and returns the chosen one.
/// The two dates show only for a custom period.
class DateFilterSheet extends StatefulWidget {
  const DateFilterSheet({super.key});

  @override
  State<DateFilterSheet> createState() => _DateFilterSheetState();
}

class _DateFilterSheetState extends State<DateFilterSheet> with Inputs {
  late final Period _opened = switch (ModalRoute.of(context)
      ?.settings
      .arguments) {
    final Period period => period,
    _ => listPeriod(datePeriods.first),
  };
  late int _selected = datePeriods.indexOf(_opened.label).clamp(0, 5);

  bool get _custom => _selected == datePeriods.length - 1;

  /// The typed days, in order.
  Period get _period {
    if (!_custom) return listPeriod(datePeriods[_selected]);
    final from = dateIn(text('from')) ?? _opened.from;
    final to = dateIn(text('to')) ?? _opened.to;
    return to.isBefore(from)
        ? Period(datePeriods.last, to, from)
        : Period(datePeriods.last, from, to);
  }

  Widget _customDates() {
    final start = DateTime(now().year, now().month);
    final custom = _opened.label == datePeriods.last;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Gap(10),
        Halves(
          AppField.picker(
            label: 'من تاريخ',
            controller: input('from', (custom ? _opened.from : start).numeric),
            height: 48,
            dense: true,
            isDate: true,
          ),
          AppField.picker(
            label: 'إلى تاريخ',
            controller: input('to', (custom ? _opened.to : now()).numeric),
            height: 48,
            dense: true,
            isDate: true,
          ),
          gap: 12,
        ),
        const Gap(15),
        const BodyText(
          'اختر الفترة التي تريد عرض فواتيرها.',
          size: 12,
          line: 38,
        ),
        const Gap(36),
      ],
    );
  }

  @override
  Widget build(BuildContext context) => AppSheet(
    title: 'الفترة الزمنية',
    titleSize: 25,
    gap: 8,
    action: AppButton(
      'عرض النتائج',
      onTap: () => Navigator.of(context).pop<Object?>(_period),
    ),
    children: [
      ChoiceGroup(
        [for (final period in datePeriods) Choice(period)],
        selected: _selected,
        gap: 12,
        onChanged: (index) => setState(() => _selected = index),
      ),
      AnimatedSize(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        alignment: Alignment.topCenter,
        child: _custom ? _customDates() : const Gap(20),
      ),
    ],
  );
}

/// Sheet with one list of choices, such as حالة الدفع (03.03 و05.03) and نوع
/// المرتجع (06.03). Opens with the current choice and returns the new one.
class ChoiceFilterSheet extends StatefulWidget {
  const ChoiceFilterSheet({
    super.key,
    required this.title,
    required this.choices,
    required this.minHeight,
  });

  final String title;
  final Map<String, Tone> choices;
  final double minHeight;

  @override
  State<ChoiceFilterSheet> createState() => _ChoiceFilterSheetState();
}

class _ChoiceFilterSheetState extends State<ChoiceFilterSheet> {
  late final _labels = widget.choices.keys.toList();
  late int _selected = switch (ModalRoute.of(context)?.settings.arguments) {
    final String label when _labels.contains(label) => _labels.indexOf(label),
    _ => 0,
  };

  @override
  Widget build(BuildContext context) => AppSheet(
    minHeight: widget.minHeight,
    title: widget.title,
    titleSize: 25,
    gap: 8,
    action: AppButton(
      'عرض النتائج',
      onTap: () => Navigator.of(context).pop<Object?>(_labels[_selected]),
    ),
    children: [
      RadioList(
        _labels,
        tones: widget.choices.values.toList(),
        selected: _selected,
        gap: 10,
        onChanged: (index) => _selected = index,
      ),
      const Gap(13),
    ],
  );
}
