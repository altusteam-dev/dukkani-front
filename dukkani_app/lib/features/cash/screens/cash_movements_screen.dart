import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';
import '../../reports/widgets/shop_period_field.dart';

/// سجل حركات الصندوق (09.08).
class CashMovementsScreen extends StatefulWidget {
  const CashMovementsScreen({super.key});

  @override
  State<CashMovementsScreen> createState() => _CashMovementsScreenState();
}

class _CashMovementsScreenState extends State<CashMovementsScreen> with Inputs {
  /// The invoice behind [move], the list of conversions or the move itself.
  void _open(CashMove move) {
    shop.open(move);
    final source = switch (move.kind) {
      CashKind.sale => shop.openSource('بيع ${move.reference}'),
      CashKind.purchase => shop.openSource('شراء ${move.reference}'),
      CashKind.refund => shop.openSource('مرتجع ${move.reference}'),
      CashKind.conversion => '/cash/conversions',
      _ => null,
    };
    context.go(source ?? '/cash/movement');
  }

  static String _detail(CashMove move) => [
    if (move.reference.isNotEmpty) move.reference,
    if (move.note.isNotEmpty) move.note,
    move.reference.isEmpty && move.note.isEmpty
        ? move.time.clock12
        : move.account.shortLabel,
    if (move.cancelled) 'ملغاة',
  ].join(' · ');

  @override
  Widget build(BuildContext context) {
    final shop = context.shop;
    final search = input('search');
    final moves = [
      for (final move in shop.cashMoves.value)
        if (shop.period.contains(move.time) &&
            found(search.text, [
              move.title,
              move.reference,
              move.note,
              move.id,
              move.account.label,
            ]))
          move,
    ];
    return AppPage(
      title: 'سجل حركات الصندوق',
      children: [
        const ShopPeriodField(),
        const Gap(12),
        SearchField('ابحث عن حركة أو مرجع', controller: search),
        const Gap(12),
        ChoiceView(
          const ['الكل', 'مقبوض', 'مدفوع'],
          columns: 3,
          builder: (index) {
            final shown = [
              for (final move in moves)
                if (index == 0 || (move.amount > 0) == (index == 1)) move,
            ];
            if (shown.isEmpty) {
              return const BodyText(
                'لا توجد حركات مطابقة',
                center: true,
                line: 48,
              );
            }
            return RowList([
              for (final move in shown)
                RowData(
                  move.title,
                  subtitle: _detail(move),
                  value: move.account == Account.dollars
                      ? signed(move.amount, as: dollars)
                      : signed(move.amount),
                  tone: move.amount > 0 ? Tone.positive : Tone.critical,
                  onTap: () => _open(move),
                ),
            ], height: 66);
          },
        ),
      ],
    );
  }
}
