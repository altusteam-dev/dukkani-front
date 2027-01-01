import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// سجل حركات المخزون (04.18).
class StockMovementsScreen extends StatefulWidget {
  const StockMovementsScreen({super.key});

  @override
  State<StockMovementsScreen> createState() => _StockMovementsScreenState();
}

class _StockMovementsScreenState extends State<StockMovementsScreen>
    with Inputs {
  @override
  Widget build(BuildContext context) {
    final product = context.shop.product;
    final name = input('period', 'هذا الأسبوع').text;
    final period = Period.named(name);
    final moves = [
      for (final move in shop.movesOf(product))
        if (period.contains(move.time)) move,
    ];
    return AppPage(
      title: 'سجل حركات المخزون',
      children: [
        RowList([
          RowData(product.name, value: amountOf(product.stock, product.unit)),
        ], height: 54),
        const Gap(10),
        AppField.picker(
          label: 'الفترة',
          options: FieldOptions.periods,
          controller: input('period'),
        ),
        const Gap(12),
        FieldLabel('الحركة', line: 28),
        const Gap(6),
        ChoiceView(
          const ['الكل', 'زيادة', 'نقص'],
          columns: 3,
          gap: 8,
          builder: (index) {
            final rows = [
              for (final move in moves)
                if (index == 0 || (move.quantity > 0) == (index == 1))
                  RowData(
                    move.title,
                    subtitle: '${move.time.named} · ${move.time.clock24}',
                    value: signed(move.quantity),
                    onTap: () {
                      shop.open(move);
                      context.go('/stock/movement');
                    },
                  ),
            ];
            return Stacked([
              if (rows.isEmpty)
                const BodyText(
                  'لا توجد حركات في هذه الفترة',
                  center: true,
                  line: 48,
                ),
              RowList(rows, height: 72, gap: 10),
            ]);
          },
        ),
      ],
    );
  }
}
