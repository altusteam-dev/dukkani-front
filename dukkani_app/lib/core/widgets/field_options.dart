/// Choices of the drop-down fields. Sample lists: the design draws the closed
/// fields only. The database will replace those that the owner can change.
abstract final class FieldOptions {
  static const currencies = ['ليرة سورية', 'دولار'];
  static const priceCurrencies = ['الليرة السورية', 'الدولار'];
  static const methods = ['نقداً', 'شام كاش'];
  static const methodsWithCurrency = [
    'نقداً — ليرة',
    'نقداً — دولار',
    'شام كاش — ليرة',
  ];
  static const units = ['قطعة', 'باكيت', 'كرتونة'];
  static const batches = ['B-014', 'B-015'];
  static const depositReasons = ['فراطة', 'رأس مال', 'أخرى'];
  static const withdrawReasons = ['سحب شخصي', 'فراطة', 'أخرى'];
  static const reports = [
    'تقرير المبيعات',
    'الأرباح والخسائر',
    'المشتريات',
    'المخزون',
    'الديون والتسديدات',
    'المصروفات',
    'المرتجعات والاستبدال',
    'السيولة والأرصدة',
    'المنتجات الأكثر والأقل مبيعاً',
    'إحصاءات التصنيفات',
    'تقارير الجرد والتسويات',
  ];
  static const periods = [
    'يوم العمل الحالي',
    'يوم العمل السابق',
    'هذا الأسبوع',
    'هذا الشهر',
    'هذه السنة',
  ];
  static const debtPeriods = [
    'كل التواريخ',
    'هذا الأسبوع',
    'هذا الشهر',
    'هذه السنة',
  ];
  static const debtMovements = [
    'كل الحركات',
    'فاتورة بيع',
    'دين يدوي',
    'تسديد',
    'مرتجع',
    'إعفاء',
  ];
  static const productOrders = ['قيمة المبيعات الصافية', 'الكمية المباعة'];
  static const backupFrequencies = ['يومياً', 'أسبوعياً', 'شهرياً'];
  static const sheets = ['Products', 'Sheet2'];
  static const columns = [
    'Product name',
    'Cost',
    'Price',
    'Barcode',
    'Stock',
    'Category',
    'غير مربوط',
  ];
}
