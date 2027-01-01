import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../shop/data/shop_store.dart';
import '../../../data/shop.dart';
import '../statement.dart';

/// Preview of the printed page. Paper stays white in both modes, so it uses
/// the light colours directly.
class StatementPaper extends StatelessWidget {
  const StatementPaper(this.statement, {super.key});

  final Statement statement;

  static const _colors = AppColors.light;

  static Text _center(String text, TextStyle style) =>
      Text(text, textAlign: TextAlign.center, style: style);

  @override
  Widget build(BuildContext context) {
    final ink = _colors.textPrimary;
    final hint = _colors.textHint;
    final divider = Divider(height: 1, color: _colors.divider);
    return FittedBox(
      child: Container(
        width: 342,
        padding: const EdgeInsets.fromLTRB(14, 7, 14, 5),
        decoration: BoxDecoration(
          color: _colors.card,
          borderRadius: BorderRadius.circular(2),
          border: Border.all(color: _colors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _center('دكّـاني', AppText.black(25, line: 32, color: ink)),
            const Gap(2),
            _center(
              shopStore.value.name,
              AppText.medium(10, line: 16, color: ink),
            ),
            _center('كشف حساب مدين', AppText.bold(14, line: 23, color: ink)),
            const Gap(4),
            divider,
            const Gap(6),
            Text(
              statement.debtor.name,
              style: AppText.bold(14, line: 23, color: ink),
            ),
            Text(
              statement.periodLabel,
              style: AppText.regular(10, line: 19, color: hint),
            ),
            const Gap(7),
            _Totals(statement),
            const Gap(12),
            _Movements(statement),
            const Gap(6),
            divider,
            const Gap(3),
            Row(
              children: [
                Expanded(
                  child: Text(
                    'تم إنشاء الكشف بواسطة دكاني',
                    style: AppText.regular(8, line: 19, color: hint),
                  ),
                ),
                Text('1 / 1', style: AppText.regular(8, line: 19, color: hint)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Totals extends StatelessWidget {
  const _Totals(this.statement);

  final Statement statement;

  @override
  Widget build(BuildContext context) {
    const colors = StatementPaper._colors;
    final ink = colors.textPrimary;
    return Container(
      padding: const EdgeInsets.fromLTRB(10, 6, 10, 3),
      decoration: BoxDecoration(
        color: colors.page,
        borderRadius: BorderRadius.circular(7),
      ),
      child: Column(
        children: [
          for (final (label, value) in statement.totals)
            Row(
              children: [
                Expanded(
                  child: Text(
                    label,
                    style: AppText.regular(10, line: 17, color: ink),
                  ),
                ),
                Text(value, style: AppText.medium(11, line: 17, color: ink)),
              ],
            ),
          const Gap(2),
          Divider(height: 1, color: colors.border),
          const Gap(2),
          Row(
            children: [
              Expanded(
                child: Text(
                  'الرصيد النهائي',
                  style: AppText.bold(11, line: 23, color: ink),
                ),
              ),
              Text(
                pounds(statement.balance),
                style: AppText.bold(15, line: 23, color: ink),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Movements extends StatelessWidget {
  const _Movements(this.statement);

  final Statement statement;

  static const _widths = [58, 106, 74, 76];

  @override
  Widget build(BuildContext context) {
    const colors = StatementPaper._colors;
    final ink = colors.textPrimary;
    Widget row(
      List<String> cells,
      Color color, {
      bool heading = false,
    }) => Container(
      decoration: BoxDecoration(
        color: color,
        borderRadius: heading ? BorderRadius.circular(3) : null,
        border: heading
            ? null
            : Border(bottom: BorderSide(color: colors.divider)),
      ),
      child: Row(
        children: [
          for (final (i, cell) in cells.indexed)
            Expanded(
              flex: _widths[i],
              child: Text(
                cell,
                textAlign: TextAlign.center,
                style: (heading
                    ? AppText.bold
                    : i == 3
                    ? AppText.medium
                    : AppText.regular)(10, line: heading ? 22 : 21, color: ink),
              ),
            ),
        ],
      ),
    );
    return Column(
      children: [
        row(
          const ['التاريخ', 'الحركة', 'المبلغ', 'الرصيد'],
          colors.neutral,
          heading: true,
        ),
        for (final (i, cells) in statement.rows.indexed)
          row(cells, i.isEven ? colors.card : colors.page),
      ],
    );
  }
}
