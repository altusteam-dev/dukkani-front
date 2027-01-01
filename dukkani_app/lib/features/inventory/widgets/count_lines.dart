import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// Colour of a counted line: fewer, more or the same as recorded.
Tone countTone(CountLine line) => line.difference < 0
    ? Tone.critical
    : line.difference > 0
    ? Tone.caution
    : Tone.positive;

/// «منتجان», «5 منتجات».
String countOf(int products) => switch (products) {
  0 => 'لا منتجات',
  1 => 'منتج واحد',
  2 => 'منتجان',
  _ => counted(products, 'منتجاً', 'منتجات'),
};

/// Counted products with their differences.
class CountLines extends StatelessWidget {
  const CountLines(this.lines, {super.key, this.onPick});

  final List<CountLine> lines;
  final ValueChanged<CountLine>? onPick;

  @override
  Widget build(BuildContext context) => lines.isEmpty
      ? const BodyText('لا توجد منتجات هنا', center: true, line: 48)
      : RowList([
          for (final line in lines)
            RowData(
              line.name,
              subtitle:
                  '${money(line.recorded)} مسجل · '
                  '${money(line.counted ?? line.recorded)} فعلي',
              value: signed(line.difference),
              tone: countTone(line),
              onTap: onPick == null ? null : () => onPick!(line),
            ),
        ], height: 66);
}
