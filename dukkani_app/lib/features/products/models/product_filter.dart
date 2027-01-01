import '../../../data/models.dart';
import '../data/category_store.dart';

/// Orders offered above a product list.
enum ProductSort {
  priority('حسب الأولوية'),
  newest('آخر إضافة'),
  lowest('الأقل كمية'),
  highest('الأكثر كمية'),
  name('حسب الاسم'),
  category('حسب التصنيف');

  const ProductSort(this.label);

  final String label;

  /// [priority] and [newest] keep the order the list arrives in.
  List<Product> apply(Iterable<Product> products) {
    final list = [...products];
    switch (this) {
      case priority || newest:
        break;
      case lowest:
        list.sort((a, b) => a.stock.compareTo(b.stock));
      case highest:
        list.sort((a, b) => b.stock.compareTo(a.stock));
      case name:
        list.sort((a, b) => a.name.compareTo(b.name));
      case category:
        list.sort((a, b) => a.categoryId.compareTo(b.categoryId));
    }
    return list;
  }
}

/// Stock level a product list can be narrowed to.
enum StockLevel {
  all('الكل'),
  available('متوفر'),
  low('منخفض'),
  out('نافد'),
  negative('سالب');

  const StockLevel(this.label);

  final String label;

  bool matches(Product product) => switch (this) {
    all => true,
    available => !product.isLow,
    low => !product.isOut && product.isLow,
    out => product.stock == 0,
    negative => product.stock < 0,
  };
}

class ProductFilter {
  const ProductFilter({this.category, this.level = StockLevel.all});

  /// Null means every category.
  final String? category;
  final StockLevel level;

  bool get isOn => category != null || level != StockLevel.all;

  bool matches(Product product) =>
      (category == null ||
          categoryStore.nameOf(product.categoryId) == category) &&
      level.matches(product);
}
