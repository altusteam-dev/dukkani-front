import 'package:material_ui/material_ui.dart';

import '../../../core/remembered.dart';
import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';
import '../data/category_store.dart';

/// Fields shared by the forms that add and edit a product.
mixin ProductForm<T extends StatefulWidget> on Inputs<T> {
  late final photo = ValueNotifier(old?.hasPhoto ?? false);
  late final packs = ValueNotifier<List<Pack>>(old?.packs ?? const []);

  /// Whether the price follows the dollar.
  late bool inDollars = old?.priceUsd != null;

  /// The product being edited. Null for a new one.
  Product? get old => null;

  num get typedPrice =>
      inDollars ? number('priceUsd') * shop.rate.value.value : number('price');

  /// The barcode belongs to another product.
  Product? get sameBarcode {
    final owner = shop.productByBarcode(text('barcode'));
    return owner?.id == old?.id ? null : owner;
  }

  bool get complete =>
      has('name') &&
      typedPrice > 0 &&
      number('cost') > 0 &&
      sameBarcode == null;

  void save() {
    final old = this.old;
    final product = Product(
      id: old?.id ?? shop.newId(),
      name: text('name'),
      categoryId: categoryStore.idOf(text('category')),
      price: (typedPrice * 100).round() / 100,
      priceUsd: inDollars ? number('priceUsd') : null,
      cost: number('cost'),
      stock: old?.stock ?? number('quantity'),
      minimum: has('minimum')
          ? number('minimum')
          : recall<num>('stock.minimum', 5),
      barcode: text('barcode'),
      unit: has('unit') ? text('unit') : 'قطعة',
      hasPhoto: photo.value,
      packs: packs.value,
      batches: [
        ...?old?.batches,
        if (has('expiry'))
          Batch(
            'الدفعة الأولى',
            number('quantity'),
            expiry: dateIn(text('expiry')),
            received: now(),
          ),
      ],
      tracksBatches: tracksBatches ?? has('expiry'),
    );
    old == null ? shop.addProduct(product) : shop.updateProduct(product);
  }

  bool? get tracksBatches => null;

  /// Saves the product and shows it in place of the form.
  void saveNew() {
    save();
    context.finish('/products/details', leaving: '/products/add');
    showNote(context, 'تمت إضافة «${text('name')}»');
  }

  void openPacks() => context.go('/products/packaging', arguments: packs);

  /// Why [complete] is false, when it is not an empty field.
  Widget get barcodeWarning => sameBarcode == null
      ? const SizedBox.shrink()
      : Padding(
          padding: const EdgeInsets.only(top: 12),
          child: InfoNote(
            'هذا الباركود مستخدم للمنتج «${sameBarcode!.name}».',
            tone: Tone.caution,
          ),
        );

  @override
  void dispose() {
    photo.dispose();
    packs.dispose();
    super.dispose();
  }
}
