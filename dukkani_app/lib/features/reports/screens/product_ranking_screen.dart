import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';
import '../report.dart';
import '../widgets/shop_period_field.dart';

/// ترتيب المنتجات: الأكثر مبيعاً (08.11) والأقل مبيعاً (08.12) في صفحة واحدة.
class ProductRankingScreen extends StatefulWidget {
  const ProductRankingScreen({super.key, this.least = false});

  /// Opens on the products that sell least.
  final bool least;

  @override
  State<ProductRankingScreen> createState() => _ProductRankingScreenState();
}

class _ProductRankingScreenState extends State<ProductRankingScreen>
    with Inputs {
  late bool _least = widget.least;

  Widget _rows() {
    final rows = context.shop.ranking(
      least: _least,
      byPieces: text('order') == FieldOptions.productOrders.last,
    );
    return rows.isEmpty
        ? const BodyText('لا توجد مبيعات في الفترة', center: true, line: 48)
        : RowList(rows, height: 66);
  }

  @override
  Widget build(BuildContext context) => AppPage(
    title: 'ترتيب المنتجات',
    action: AppButton(
      'تصدير التقرير',
      onTap: () => context.go(
        '/reports/export',
        arguments: 'المنتجات الأكثر والأقل مبيعاً',
      ),
    ),
    children: [
      const ShopPeriodField(),
      const Gap(12),
      ChoiceGroup(
        const [Choice('الأكثر مبيعاً'), Choice('الأقل مبيعاً')],
        selected: _least ? 1 : 0,
        onChanged: (index) => setState(() => _least = index == 1),
      ),
      const Gap(12),
      AppField.picker(
        label: 'أساس الترتيب',
        options: FieldOptions.productOrders,
        controller: input('order', FieldOptions.productOrders.first),
      ),
      const Gap(12),
      InPlace(value: _least, child: _rows()),
      const Gap(8),
      const InfoNote(
        'تراعى المرتجعات والتصحيحات. المقارنة بالكمية تتطلب وحدات متوافقة.',
        minHeight: 64,
      ),
    ],
  );
}
