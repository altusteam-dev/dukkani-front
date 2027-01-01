/// The time. Tests replace it.
DateTime Function() clock = DateTime.now;
DateTime now() => clock();

const _months = [
  'يناير', 'فبراير', 'مارس', 'أبريل', 'مايو', 'يونيو', //
  'يوليو', 'أغسطس', 'سبتمبر', 'أكتوبر', 'نوفمبر', 'ديسمبر',
];
const _weekdays = [
  'الاثنين', 'الثلاثاء', 'الأربعاء', 'الخميس', 'الجمعة', 'السبت', 'الأحد', //
];

String _two(int number) => '$number'.padLeft(2, '0');

/// The start of the day [time] is in.
DateTime dayOf(DateTime time) => DateTime(time.year, time.month, time.day);

/// How many days ago [time] was. Today is 0.
int daysAgo(DateTime time) =>
    (dayOf(now()).difference(dayOf(time)).inHours / 24).round();

extension DateText on DateTime {
  /// 11/12/2026
  String get numeric => '${_two(day)}/${_two(month)}/$year';

  /// 11 ديسمبر
  String get named => '$day ${_months[month - 1]}';

  /// الأربعاء، 9 ديسمبر
  String get full => '${_weekdays[weekday - 1]}، $named';

  /// 03:00
  String get clock24 => '${_two(hour)}:${_two(minute)}';

  /// 10:45 ص
  String get clock12 =>
      '${_two(hour % 12 == 0 ? 12 : hour % 12)}:${_two(minute)} '
      '${hour < 12 ? 'ص' : 'م'}';

  /// اليوم, الأمس or the date.
  String get relative => switch (daysAgo(this)) {
    0 => 'اليوم',
    1 => 'الأمس',
    _ => named,
  };
}

/// Date written as 11/12/2026. Null if [text] is something else.
DateTime? dateIn(String text) {
  final parts = text.split('/').map(int.tryParse).toList();
  if (parts.length != 3 || parts.contains(null)) return null;
  return DateTime(parts[2]!, parts[1]!, parts[0]!);
}

/// A day picked in a form, at the current time so that it sorts well.
DateTime momentIn(String text) {
  final day = dateIn(text);
  final time = now();
  return day == null || dayOf(day) == dayOf(time)
      ? time
      : DateTime(day.year, day.month, day.day, time.hour, time.minute);
}

/// Days from [from] to [to], both included.
class Period {
  const Period(this.label, this.from, this.to);

  factory Period.today() => Period('يوم العمل الحالي', dayOf(now()), now());

  static const names = [
    'يوم العمل الحالي',
    'يوم العمل السابق',
    'هذا الأسبوع',
    'هذا الشهر',
    'هذه السنة',
  ];

  factory Period.named(String name) {
    final today = dayOf(now());
    final from = switch (names.indexOf(name)) {
      1 => today.subtract(const Duration(days: 1)),
      2 => today.subtract(const Duration(days: 6)),
      3 => DateTime(today.year, today.month),
      4 => DateTime(today.year),
      _ => today,
    };
    return Period(name, from, name == names[1] ? from : today);
  }

  final String label;
  final DateTime from;
  final DateTime to;

  bool contains(DateTime time) =>
      !dayOf(time).isBefore(dayOf(from)) && !dayOf(time).isAfter(dayOf(to));
}
