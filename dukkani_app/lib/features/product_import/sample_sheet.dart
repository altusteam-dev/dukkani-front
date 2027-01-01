import '../../data/shop.dart';

/// Row of the sample Excel file.
class SheetRow {
  const SheetRow(
    this.row,
    this.name,
    this.category, {
    this.price = 0,
    this.cost = 0,
    this.stock = 0,
    this.problem,
  });

  final int row;
  final String name;

  /// Id of its category.
  final String category;
  final num price;
  final num cost;
  final num stock;

  /// Why it can't be added. Null for a good row.
  final String? problem;

  /// The product of the shop with the same name.
  Product? get existing =>
      shop.products.value.where((p) => p.name == name).firstOrNull;
}

/// Stands in for reading the chosen file.
const sampleSheet = [
  SheetRow(2, 'حليب كامل الدسم', 'dairy', price: 35, cost: 28, stock: 24),
  SheetRow(3, 'أرز 1 كغ', 'food', price: 58, cost: 46, stock: 25),
  SheetRow(4, 'عدس أخضر 1 كغ', 'food', price: 48, cost: 39, stock: 20),
  SheetRow(5, 'برغل خشن 1 كغ', 'food', price: 36, cost: 29, stock: 18),
  SheetRow(6, 'فول حب 1 كغ', 'food', price: 52, cost: 43, stock: 15),
  SheetRow(7, 'معجون طماطم', 'food', price: 27, cost: 21, stock: 30),
  SheetRow(8, 'زهورات شامية', 'drinks', price: 40, cost: 31, stock: 12),
  SheetRow(9, 'شراب التوت', 'drinks', price: 55, cost: 44, stock: 10),
  SheetRow(10, 'جبنة عكاوي', 'dairy', price: 82, cost: 69, stock: 8),
  SheetRow(11, 'سمسمية بالفستق', 'sweets', price: 60, cost: 48, stock: 14),
  SheetRow(12, 'كاتو بالشوكولا', 'sweets', price: 12, cost: 8, stock: 40),
  SheetRow(13, 'صابون غار', 'cleaning', price: 25, cost: 18, stock: 35),
  SheetRow(14, 'مناديل معطرة', 'personalCare', price: 18, cost: 13, stock: 22),
  SheetRow(18, '', 'food', price: 30, problem: 'الاسم فارغ'),
  SheetRow(32, 'زعتر حلبي', 'food', problem: 'تكلفة غير صالحة'),
  SheetRow(41, 'شاي أخضر', 'drinks', problem: 'باركود مكرر داخل الملف'),
  SheetRow(56, 'كبريت', 'kitchen', problem: 'وحدة غير مدعومة'),
];

Iterable<SheetRow> get rejectedRows =>
    sampleSheet.where((row) => row.problem != null);
Iterable<SheetRow> get matchingRows =>
    sampleSheet.where((row) => row.problem == null && row.existing != null);
Iterable<SheetRow> get newRows =>
    sampleSheet.where((row) => row.problem == null && row.existing == null);

/// What the last import did, for the result screen.
class ImportResult {
  const ImportResult({this.added = 0, this.updated = 0, this.rejected = 0});

  final int added;
  final int updated;
  final int rejected;
}
