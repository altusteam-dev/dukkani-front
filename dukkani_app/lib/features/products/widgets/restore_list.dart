import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// Products that left the shop. The button under the chosen one brings it
/// back.
class RestoreList extends StatefulWidget {
  const RestoreList(
    this.products, {
    super.key,
    required this.row,
    required this.empty,
  });

  final List<Product> products;
  final RowData Function(Product) row;
  final String empty;

  @override
  State<RestoreList> createState() => _RestoreListState();
}

class _RestoreListState extends State<RestoreList> {
  String? _chosen;

  void _restore(Product product) {
    shop.updateProduct(product.copyWith(state: ProductState.active));
    showNote(context, 'تمت استعادة «${product.name}»');
  }

  @override
  Widget build(BuildContext context) {
    final products = widget.products;
    final chosen =
        products.where((p) => p.id == _chosen).firstOrNull ??
        products.firstOrNull;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (products.isEmpty) BodyText(widget.empty, center: true, line: 48),
        for (final product in products) ...[
          ListRow(
            widget.row(product),
            height: 72,
            selected: product == chosen,
            onTap: () => setState(() => _chosen = product.id),
          ),
          const Gap(10),
          if (product == chosen) ...[
            AppButton.card('استعادة المنتج', onTap: () => _restore(product)),
            const Gap(12),
          ],
        ],
      ],
    );
  }
}
