import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../widgets/product_picker.dart';
import '../../../data/shop.dart';

/// Adds products to an invoice under review.
class AddProductsScreen extends StatefulWidget {
  const AddProductsScreen({super.key});

  @override
  State<AddProductsScreen> createState() => _AddProductsScreenState();
}

class _AddProductsScreenState extends State<AddProductsScreen> {
  final Map<String, num> _counts = {};

  void _confirm() {
    var draft = shop.draft.value;
    for (final MapEntry(key: id, value: count) in _counts.entries) {
      final product = shop.productById(id);
      if (product == null || count <= 0) continue;
      draft = draft.put(product, draft.quantityOf(id) + count);
    }
    shop.draft.value = draft;
    context.back();
  }

  @override
  Widget build(BuildContext context) {
    final pieces = _counts.values.fold<num>(0, (sum, n) => sum + n);
    return AppScaffold(
      bottom: ActionArea(
        child: AppButton(
          pieces == 0
              ? 'إضافة إلى الفاتورة'
              : 'إضافة إلى الفاتورة (${money(pieces)})',
          enabled: pieces > 0,
          onTap: _confirm,
        ),
      ),
      body: Column(
        children: [
          const ScreenHeader('إضافة منتجات', size: 26),
          Expanded(
            child: ProductPicker(
              countOf: (product) => _counts[product.id] ?? 0,
              onCount: (product, count) =>
                  setState(() => _counts[product.id] = count),
            ),
          ),
        ],
      ),
    );
  }
}
