# التنقل بين الشاشات (من الـ prototype)

## 01.01 | الرئيسية / V2 (`40:4917`)
- Notifications: ON_CLICK>NODE:NAVIGATE → 01.02 | الرئيسية / الإشعارات
- Primary action / Scan barcode: ON_CLICK>NODE:NAVIGATE → 02.01 | مسح الباركود / Compact
- USD exchange rate: ON_CLICK>NODE:NAVIGATE → 09.01 | الإعدادات والمزيد / تلقائي
- Manual invoice action: ON_CLICK>NODE:NAVIGATE → 90.41 | واجهات بحاجة للتصنيف / جديدة
- View all invoices: ON_CLICK>NODE:NAVIGATE → 03.01 | المبيعات والفواتير / المبيعات
- Invoice search: ON_CLICK>NODE:NAVIGATE → 03.01 | المبيعات والفواتير / المبيعات
- Invoice #1042: ON_CLICK>NODE:NAVIGATE → 03.12 | المبيعات والفواتير / تفاصيل فاتورة بيع
- المزيد: ON_CLICK>NODE:NAVIGATE → 09.03 | الإعدادات والمزيد / المزيد
- الديون: ON_CLICK>NODE:NAVIGATE → 07.01 | الديون / الديون
- الفواتير: ON_CLICK>NODE:NAVIGATE → 03.01 | المبيعات والفواتير / المبيعات
- المنتجات: ON_CLICK>NODE:NAVIGATE → 04.07 | المنتجات / المنتجـات

## 01.02 | الرئيسية / الإشعارات (`54:19842`)
- Button / back: ON_CLICK>BACK
- Row / منتجات نافدة: ON_CLICK>NODE:NAVIGATE → 90.89 | واجهات بحاجة للتصنيف / منتجات نافدة
- Row / منتجات منخفضة المخزون: ON_CLICK>NODE:NAVIGATE → 90.88 | واجهات بحاجة للتصنيف / نواقص المحل
- Row / دفعات قريبة الانتهاء: ON_CLICK>NODE:NAVIGATE → 90.95 | واجهات بحاجة للتصنيف / صلاحية المنتجات
- Row / تعذر تحديث سعر الصرف: ON_CLICK>NODE:NAVIGATE → 90.26 | واجهات بحاجة للتصنيف / تعذر تحديث سعر الصرف
- Row / فشل النسخ الاحتياطي: ON_CLICK>NODE:NAVIGATE → 09.56 | الإعدادات والمزيد / فشل النسخ الاحتياطي
- Row / الترخيص التجريبي: ON_CLICK>NODE:NAVIGATE → 10.10 | النظام والترخيص / الترخيص والتفعيل

## 02.01 | مسح الباركود / Compact (`43:5315`)
- Back to home: ON_CLICK>NODE:NAVIGATE → 01.01 | الرئيسية / V2
- back: ON_CLICK>BACK
- Expand sheet: ON_CLICK>NODE:NAVIGATE → 02.02 | مسح الباركود / Expanded;ON_DRAG>NODE:NAVIGATE → 02.02 | مسح الباركود / Expanded
- Product / حليب كامل الدسم: ON_CLICK>NODE:OVERLAY → 90.67 | واجهات بحاجة للتصنيف / تعديل بند
- Continue to checkout: ON_CLICK>NODE:NAVIGATE → 90.42 | واجهات بحاجة للتصنيف / مراجعة الفاتورة

## 02.02 | مسح الباركود / Expanded (`43:5484`)
- Back to home: ON_CLICK>NODE:NAVIGATE → 01.01 | الرئيسية / V2
- back: ON_CLICK>BACK
- Collapse sheet: ON_CLICK>NODE:NAVIGATE → 02.01 | مسح الباركود / Compact;ON_DRAG>NODE:NAVIGATE → 02.01 | مسح الباركود / Compact
- Product / حليب كامل الدسم: ON_CLICK>NODE:OVERLAY → 90.67 | واجهات بحاجة للتصنيف / تعديل بند
- Continue to checkout: ON_CLICK>NODE:NAVIGATE → 90.42 | واجهات بحاجة للتصنيف / مراجعة الفاتورة

## 02.03 | مسح الباركود / باركود غير معروف (`54:19678`)
- Button / close: ON_CLICK>BACK
- Action / البحث اليدوي عن المنتج: ON_CLICK>NODE:NAVIGATE → 90.41 | واجهات بحاجة للتصنيف / جديدة
- Action / إضافة منتج جديد: ON_CLICK>NODE:NAVIGATE → ARCHIVE / 04.13 | المنتجات / إضافة منتج بالباركود
- Action / متابعة المسح: ON_CLICK>NODE:NAVIGATE → 02.01 | مسح الباركود / Compact

## 02.05 | مسح الباركود / البحث بالباركود (`46:6771`)
- back: ON_CLICK>BACK

## 02.06 | مسح الباركود / نتائج البحث (`54:20020`)
- Button / back: ON_CLICK>BACK
- Row / حليب كامل الدسم: ON_CLICK>NODE:NAVIGATE → 04.13 | المنتجات / تفاصيل المنتج

## 03.01 | المبيعات والفواتير / المبيعات (`26:928`)
- مرتجع جديد: ON_CLICK>NODE:NAVIGATE → 03.05 | المبيعات والفواتير / اختيار الفاتورة
- المرتجعات: ON_CLICK>NODE:NAVIGATE → 06.01 | المرتجعات / المرتجعات
- المشتريات: ON_CLICK>NODE:NAVIGATE → 05.01 | المشتريات / المشتريـات
- Suspended invoices: ON_CLICK>NODE:NAVIGATE → 03.04 | المبيعات والفواتير / الفواتير المعلقة
- Payment status filter: ON_CLICK>NODE:OVERLAY → 90.72 | واجهات بحاجة للتصنيف / فلتر حالة الدفع
- Date filter: ON_CLICK>NODE:OVERLAY → 90.71 | واجهات بحاجة للتصنيف / فلتر التاريخ
- Invoice #1042: ON_CLICK>NODE:NAVIGATE → 03.12 | المبيعات والفواتير / تفاصيل فاتورة بيع
- المزيد: ON_CLICK>NODE:NAVIGATE → 09.03 | الإعدادات والمزيد / المزيد
- الديون: ON_CLICK>NODE:NAVIGATE → 07.01 | الديون / الديون
- المنتجات: ON_CLICK>NODE:NAVIGATE → 04.07 | المنتجات / المنتجـات
- الرئيسية: ON_CLICK>NODE:NAVIGATE → 01.01 | الرئيسية / V2

## 03.02 | المبيعات والفواتير / فلتر التاريخ (`51:7973`)
- Apply filter: ON_CLICK>NODE:NAVIGATE → 03.01 | المبيعات والفواتير / المبيعات

## 03.03 | المبيعات والفواتير / فلتر حالة الدفع (`51:8181`)
- Apply filter: ON_CLICK>NODE:NAVIGATE → 03.01 | المبيعات والفواتير / المبيعات

## 03.04 | المبيعات والفواتير / الفواتير المعلقة (`51:8375`)
- Back: ON_CLICK>BACK

## 03.05 | المبيعات والفواتير / اختيار الفاتورة (`52:10211`)
- Back: ON_CLICK>BACK
- Item / #1042 · بيع مباشر: ON_CLICK>NODE:NAVIGATE → 03.06 | المبيعات والفواتير / تحديد البنود
- No invoice: ON_CLICK>NODE:NAVIGATE → 06.13 | المرتجعات / البيانات
- Primary action: ON_CLICK>NODE:NAVIGATE → 03.06 | المبيعات والفواتير / تحديد البنود

## 03.06 | المبيعات والفواتير / تحديد البنود (`52:10261`)
- Back: ON_CLICK>BACK
- Primary action: ON_CLICK>NODE:NAVIGATE → 03.07 | المبيعات والفواتير / التسوية

## 03.07 | المبيعات والفواتير / التسوية (`52:10316`)
- Back: ON_CLICK>BACK
- Primary action: ON_CLICK>NODE:NAVIGATE → 06.23 | المرتجعات / تم اعتماد المرتجع

## 03.08 | المبيعات والفواتير / مراجعة تصحيح البيع (`54:21599`)
- Button / back: ON_CLICK>BACK
- Action / اعتماد التصحيح: ON_CLICK>NODE:NAVIGATE → 03.12 | المبيعات والفواتير / تفاصيل فاتورة بيع

## 03.09 | المبيعات والفواتير / إلغاء فاتورة البيع (`54:21633`)
- Back: ON_CLICK>NODE:NAVIGATE → 03.01 | المبيعات والفواتير / المبيعات
- Options: ON_CLICK>NODE:NAVIGATE → 03.15 | المبيعات والفواتير / خيارات الفاتورة
- Secondary action: ON_CLICK>NODE:NAVIGATE → 03.06 | المبيعات والفواتير / تحديد البنود
- Button / close: ON_CLICK>BACK
- Action / تأكيد الإلغاء: ON_CLICK>NODE:NAVIGATE → 03.14 | المبيعات والفواتير / تعذر تعديل الفاتورة

## 03.10 | المبيعات والفواتير / إزالة الفاتورة من السجل (`54:21710`)
- Button / back: ON_CLICK>BACK
- Action / تأكيد الإزالة: ON_CLICK>NODE:NAVIGATE → 03.01 | المبيعات والفواتير / المبيعات

## 03.11 | المبيعات والفواتير / معاينة الفاتورة PDF (`54:21735`)
- Button / back: ON_CLICK>BACK

## 03.12 | المبيعات والفواتير / تفاصيل فاتورة بيع (`52:9722`)
- Back: ON_CLICK>BACK
- Options: ON_CLICK>NODE:OVERLAY → 90.73 | واجهات بحاجة للتصنيف / خيارات الفاتورة
- Secondary action: ON_CLICK>NODE:NAVIGATE → 03.05 | المبيعات والفواتير / اختيار الفاتورة
- Primary action: ON_CLICK>NODE:NAVIGATE → 03.11 | المبيعات والفواتير / معاينة الفاتورة PDF

## 03.13 | المبيعات والفواتير / تعديل فاتورة البيع (`54:21556`)
- Button / back: ON_CLICK>BACK
- Action / مراجعة التصحيح: ON_CLICK>NODE:NAVIGATE → 03.08 | المبيعات والفواتير / مراجعة تصحيح البيع

## 03.14 | المبيعات والفواتير / تعذر تعديل الفاتورة (`54:21778`)
- Button / back: ON_CLICK>BACK
- Action / عرض العمليات المرتبطة: ON_CLICK>NODE:NAVIGATE → 06.25 | المرتجعات / تفاصيل مرتجع

## 03.15 | المبيعات والفواتير / خيارات الفاتورة (`52:9959`)
- Close: ON_CLICK>BACK
- Option / تعديل الفاتورة: ON_CLICK>NODE:NAVIGATE → 03.13 | المبيعات والفواتير / تعديل فاتورة البيع
- Option / مشاركة PDF: ON_CLICK>NODE:NAVIGATE → 03.11 | المبيعات والفواتير / معاينة الفاتورة PDF
- Option / إلغاء الفاتورة: ON_CLICK>NODE:OVERLAY → 90.74 | واجهات بحاجة للتصنيف / إلغاء فاتورة البيع

## 04.01 | المنتجات / اختيار مصدر الصورة (`102:8056`)
- Button / back: ON_CLICK>BACK
- Action / حفظ المنتج: ON_CLICK>NODE:NAVIGATE → 04.13 | المنتجات / تفاصيل المنتج

## 04.02 | المنتجات (`102:7725`)
- Button / back: ON_CLICK>BACK
- Action / حفظ المنتج: ON_CLICK>NODE:NAVIGATE → 04.13 | المنتجات / تفاصيل المنتج

## 04.03 | المنتجات (`102:7798`)
- Button / back: ON_CLICK>BACK
- Action / حفظ المنتج: ON_CLICK>NODE:NAVIGATE → 04.13 | المنتجات / تفاصيل المنتج

## 04.04 | المنتجات / صورة المنتج (`102:7874`)
- Back: ON_CLICK>BACK
- Save product: ON_CLICK>NODE:NAVIGATE → 04.13 | المنتجات / تفاصيل المنتج

## 04.05 | المنتجات (`102:7968`)
- Button / back: ON_CLICK>BACK
- Action / حفظ التعديلات: ON_CLICK>NODE:NAVIGATE → 04.13 | المنتجات / تفاصيل المنتج
- Input / وحدة القياس: ON_CLICK>NODE:NAVIGATE → 90.90 | واجهات بحاجة للتصنيف / وحدة القياس
- Action / إدارة وحدات التعبئة: ON_CLICK>NODE:NAVIGATE → 90.91 | واجهات بحاجة للتصنيف / وحدات التعبئة

## 04.06 | المنتجات / خيارات تعديل الصورة (`102:8154`)
- Button / back: ON_CLICK>BACK
- Action / حفظ التعديلات: ON_CLICK>NODE:NAVIGATE → 04.13 | المنتجات / تفاصيل المنتج
- Input / وحدة القياس: ON_CLICK>NODE:NAVIGATE → 90.90 | واجهات بحاجة للتصنيف / وحدة القياس
- Action / إدارة وحدات التعبئة: ON_CLICK>NODE:NAVIGATE → 90.91 | واجهات بحاجة للتصنيف / وحدات التعبئة

## 04.07 | المنتجات / المنتجـات (`21:5`)
- إضافة منتج: ON_CLICK>NODE:NAVIGATE → 04.14 | المنتجات / إضافة منتج
- مسح الباركود: ON_CLICK>NODE:NAVIGATE → 02.05 | مسح الباركود / البحث بالباركود
- Search query: ON_CLICK>NODE:NAVIGATE → 02.06 | مسح الباركود / نتائج البحث
- منتجات نافدة: ON_CLICK>NODE:NAVIGATE → 90.89 | واجهات بحاجة للتصنيف / منتجات نافدة
- نواقص المحل: ON_CLICK>NODE:NAVIGATE → 90.88 | واجهات بحاجة للتصنيف / نواقص المحل
- Category label and count: ON_CLICK>NODE:NAVIGATE → 04.09 | المنتجات / الأغذية
- المزيد: ON_CLICK>NODE:NAVIGATE → 09.03 | الإعدادات والمزيد / المزيد
- الديون: ON_CLICK>NODE:NAVIGATE → 07.01 | الديون / الديون
- الفواتير: ON_CLICK>NODE:NAVIGATE → 03.01 | المبيعات والفواتير / المبيعات
- الرئيسية: ON_CLICK>NODE:NAVIGATE → 01.01 | الرئيسية / V2

## 04.08 | المنتجات / إدارة التصنيفات (`47:7183`)
- Back: ON_CLICK>BACK
- Create new category: ON_CLICK>NODE:NAVIGATE → 04.11 | المنتجات / تصنيف جديد
- Category / الأغذية: ON_CLICK>NODE:NAVIGATE → 04.09 | المنتجات / الأغذية

## 04.09 | المنتجات / الأغذية (`47:7429`)
- Back: ON_CLICK>BACK

## 04.10 | المنتجات / أرشفة التصنيف (`54:20942`)
- Button / back: ON_CLICK>BACK
- Action / تأكيد الأرشفة: ON_CLICK>NODE:NAVIGATE → 04.08 | المنتجات / إدارة التصنيفات

## 04.11 | المنتجات / تصنيف جديد (`47:7613`)
- Back: ON_CLICK>BACK
- Save category / Disabled: ON_CLICK>NODE:NAVIGATE → 04.08 | المنتجات / إدارة التصنيفات

## 04.12 | المنتجات / تعديل التصنيف (`54:20910`)
- Button / back: ON_CLICK>BACK
- Action / حفظ التعديل: ON_CLICK>NODE:NAVIGATE → 04.08 | المنتجات / إدارة التصنيفات

## 04.13 | المنتجات / تفاصيل المنتج (`46:6921`)
- Back: ON_CLICK>BACK
- Current stock overview: ON_CLICK>NODE:OVERLAY → 90.70 | واجهات بحاجة للتصنيف / خيارات المنتج
- Sale price: ON_CLICK>NODE:NAVIGATE → 04.26 | المنتجات / تعديل سعر المنتج
- Edit product: ON_CLICK>NODE:NAVIGATE → 04.15 | المنتجات / تعديل المنتج
- Replenish inventory: ON_CLICK>NODE:NAVIGATE → 04.17 | المنتجات / تزويد المخزون
- Open stock and price history: ON_CLICK>NODE:NAVIGATE → 04.18 | المنتجات / سجل حركات المخزون
- Scan another product: ON_CLICK>NODE:NAVIGATE → 02.05 | مسح الباركود / البحث بالباركود

## 04.14 | المنتجات / إضافة منتج (`54:19890`)
- Button / back: ON_CLICK>BACK
- Action / حفظ المنتج: ON_CLICK>NODE:NAVIGATE → 04.13 | المنتجات / تفاصيل المنتج

## 04.15 | المنتجات / تعديل المنتج (`54:19949`)
- Button / back: ON_CLICK>BACK
- Input / وحدة القياس: ON_CLICK>NODE:NAVIGATE → 90.90 | واجهات بحاجة للتصنيف / وحدة القياس
- Action / إدارة وحدات التعبئة: ON_CLICK>NODE:NAVIGATE → 90.91 | واجهات بحاجة للتصنيف / وحدات التعبئة
- Action / حفظ التعديلات: ON_CLICK>NODE:NAVIGATE → 04.13 | المنتجات / تفاصيل المنتج

## 04.16 | المنتجات / خيارات المنتج (`54:20060`)
- Button / close: ON_CLICK>BACK
- Action / تعديل بيانات المنتج: ON_CLICK>NODE:NAVIGATE → 04.15 | المنتجات / تعديل المنتج
- Action / تعديل سعر البيع: ON_CLICK>NODE:NAVIGATE → 04.26 | المنتجات / تعديل سعر المنتج
- Action / تسجيل تالف: ON_CLICK>NODE:NAVIGATE → 04.22 | المنتجات / تسجيل تالف
- Action / تسوية المخزون: ON_CLICK>NODE:NAVIGATE → 04.20 | المنتجات / تسوية المخزون
- Action / أرشفة أو حذف المنتج: ON_CLICK>NODE:NAVIGATE → 04.29 | المنتجات / تعذر أرشفة المنتج

## 04.17 | المنتجات / تزويد المخزون (`54:20159`)
- Button / back: ON_CLICK>BACK
- Action / متابعة الشراء: ON_CLICK>NODE:NAVIGATE → 05.16 | المشتريات / الدفع

## 04.18 | المنتجات / سجل حركات المخزون (`54:20287`)
- Button / back: ON_CLICK>BACK
- Row / فاتورة شراء #207: ON_CLICK>NODE:NAVIGATE → 04.25 | المنتجات / تفاصيل حركة المخزون

## 04.19 | المنتجات / سجل الأسعار (`54:20376`)
- Button / back: ON_CLICK>BACK

## 04.20 | المنتجات / تسوية المخزون (`54:20409`)
- Button / back: ON_CLICK>BACK
- Action / مراجعة التسوية: ON_CLICK>NODE:NAVIGATE → 04.21 | المنتجات / اعتماد تسوية المخزون

## 04.21 | المنتجات / اعتماد تسوية المخزون (`54:20444`)
- Button / back: ON_CLICK>BACK
- Action / اعتماد التسوية: ON_CLICK>NODE:NAVIGATE → 04.13 | المنتجات / تفاصيل المنتج

## 04.22 | المنتجات / تسجيل تالف (`54:20476`)
- Button / back: ON_CLICK>BACK
- Action / اعتماد التالف: ON_CLICK>NODE:NAVIGATE → 04.13 | المنتجات / تفاصيل المنتج

## 04.23 | المنتجات / المخزون السالب (`54:20520`)
- Button / back: ON_CLICK>BACK
- Action / تسجيل شراء: ON_CLICK>NODE:NAVIGATE → 05.12 | المشتريات / فارغة

## 04.24 | المنتجات / تسوية التكلفة المؤقتة (`54:20554`)
- Button / back: ON_CLICK>BACK

## 04.25 | المنتجات / تفاصيل حركة المخزون (`54:20337`)
- Button / back: ON_CLICK>BACK
- Action / عرض الفاتورة المرتبطة: ON_CLICK>NODE:NAVIGATE → 05.17 | المشتريات / تفاصيل فاتورة شراء

## 04.26 | المنتجات / تعديل سعر المنتج (`54:20208`)
- Button / back: ON_CLICK>BACK
- Action / مراجعة السعر: ON_CLICK>NODE:NAVIGATE → 04.27 | المنتجات / مراجعة تعديل السعر

## 04.27 | المنتجات / مراجعة تعديل السعر (`54:20256`)
- Button / back: ON_CLICK>BACK
- Action / اعتماد السعر: ON_CLICK>NODE:NAVIGATE → 04.13 | المنتجات / تفاصيل المنتج

## 04.28 | المنتجات / أرشفة المنتج (`54:20969`)
- Button / close: ON_CLICK>BACK
- Action / تأكيد الأرشفة: ON_CLICK>NODE:NAVIGATE → 04.30 | المنتجات / المنتجات المؤرشفة

## 04.29 | المنتجات / تعذر أرشفة المنتج (`54:21068`)
- Button / back: ON_CLICK>BACK
- Action / تسوية المخزون: ON_CLICK>NODE:NAVIGATE → 04.20 | المنتجات / تسوية المخزون

## 04.30 | المنتجات / المنتجات المؤرشفة (`54:21094`)
- Button / back: ON_CLICK>BACK
- Action / استعادة المنتج: ON_CLICK>NODE:NAVIGATE → 04.07 | المنتجات / المنتجـات

## 04.31 | المنتجات / سلة المحذوفات (`54:21128`)
- Button / back: ON_CLICK>BACK
- Action / استعادة المنتج: ON_CLICK>NODE:NAVIGATE → 04.07 | المنتجات / المنتجـات

## 04.32 | المنتجات / حذف المنتج (`54:21156`)
- Button / back: ON_CLICK>BACK
- Action / نقل إلى سلة المحذوفات: ON_CLICK>NODE:NAVIGATE → 04.31 | المنتجات / سلة المحذوفات

## 05.01 | المشتريات / المشتريـات (`27:1231`)
- شراء جديد: ON_CLICK>NODE:NAVIGATE → 05.12 | المشتريات / فارغة
- المرتجعات: ON_CLICK>NODE:NAVIGATE → 06.01 | المرتجعات / المرتجعات
- المبيعات: ON_CLICK>NODE:NAVIGATE → 03.01 | المبيعات والفواتير / المبيعات
- Outstanding purchases: ON_CLICK>NODE:NAVIGATE → 05.04 | المشتريات / المستحقات
- Payment status filter: ON_CLICK>NODE:OVERLAY → 90.76 | واجهات بحاجة للتصنيف / فلتر حالة الدفع
- Date filter: ON_CLICK>NODE:OVERLAY → 90.75 | واجهات بحاجة للتصنيف / فلتر التاريخ
- Purchase invoice #207: ON_CLICK>NODE:NAVIGATE → 05.17 | المشتريات / تفاصيل فاتورة شراء
- المزيد: ON_CLICK>NODE:NAVIGATE → 09.03 | الإعدادات والمزيد / المزيد
- الديون: ON_CLICK>NODE:NAVIGATE → 07.01 | الديون / الديون
- المنتجات: ON_CLICK>NODE:NAVIGATE → 04.07 | المنتجات / المنتجـات
- الرئيسية: ON_CLICK>NODE:NAVIGATE → 01.01 | الرئيسية / V2

## 05.02 | المشتريات / فلتر التاريخ (`51:8412`)
- Apply filter: ON_CLICK>NODE:NAVIGATE → 05.01 | المشتريات / المشتريـات

## 05.03 | المشتريات / فلتر حالة الدفع (`51:8620`)
- Apply filter: ON_CLICK>NODE:NAVIGATE → 05.01 | المشتريات / المشتريـات

## 05.04 | المشتريات / المستحقات (`51:8814`)
- Back: ON_CLICK>BACK
- Pay invoice balance: ON_CLICK>NODE:NAVIGATE → 05.05 | المشتريات / تسديد مستحق فاتورة

## 05.05 | المشتريات / تسديد مستحق فاتورة (`52:10762`)
- Back: ON_CLICK>BACK
- Primary action: ON_CLICK>NODE:NAVIGATE → 05.17 | المشتريات / تفاصيل فاتورة شراء

## 05.06 | المشتريات / تصحيح فاتورة شراء (`54:21807`)
- Button / back: ON_CLICK>BACK
- Action / مراجعة التصحيح: ON_CLICK>NODE:NAVIGATE → 05.07 | المشتريات / مراجعة تصحيح الشراء

## 05.07 | المشتريات / مراجعة تصحيح الشراء (`54:21845`)
- Button / back: ON_CLICK>BACK
- Action / اعتماد التصحيح: ON_CLICK>NODE:NAVIGATE → 05.17 | المشتريات / تفاصيل فاتورة شراء

## 05.08 | المشتريات / إلغاء فاتورة الشراء (`54:21879`)
- Back: ON_CLICK>NODE:NAVIGATE → 05.01 | المشتريات / المشتريـات
- Options: ON_CLICK>NODE:NAVIGATE → 05.20 | المشتريات / خيارات الفاتورة
- Secondary action: ON_CLICK>NODE:NAVIGATE → 06.11 | المرتجعات / تحديد البنود
- Primary action: ON_CLICK>NODE:NAVIGATE → 05.05 | المشتريات / تسديد مستحق فاتورة
- Button / close: ON_CLICK>BACK
- Action / تأكيد الإلغاء: ON_CLICK>NODE:NAVIGATE → 05.01 | المشتريات / المشتريـات

## 05.09 | المشتريات / سجل تسديدات الشراء (`54:21956`)
- Button / back: ON_CLICK>BACK
- Row / تسديد لاحق: ON_CLICK>NODE:NAVIGATE → 05.18 | المشتريات / تفاصيل تسديد شراء
- Action / تسجيل تسديد: ON_CLICK>NODE:NAVIGATE → 05.05 | المشتريات / تسديد مستحق فاتورة

## 05.10 | المشتريات / تغير تكلفة الشراء (`54:22033`)
- Button / back: ON_CLICK>BACK
- Action / اعتماد السعر المختار: ON_CLICK>NODE:NAVIGATE → 05.11 | المشتريات / تم اعتماد الشراء

## 05.11 | المشتريات / تم اعتماد الشراء (`54:22077`)
- Button / back: ON_CLICK>BACK
- Action / شراء جديد: ON_CLICK>NODE:NAVIGATE → 05.12 | المشتريات / فارغة

## 05.12 | المشتريات / فارغة (`52:10367`)
- Back: ON_CLICK>BACK
- Search: ON_CLICK>NODE:NAVIGATE → 05.13 | المشتريات / اختيار المنتج
- Add first item: ON_CLICK>NODE:NAVIGATE → 05.13 | المشتريات / اختيار المنتج

## 05.13 | المشتريات / اختيار المنتج (`52:10409`)
- Back: ON_CLICK>BACK
- Item / عصير برتقال: ON_CLICK>NODE:OVERLAY → 90.78 | واجهات بحاجة للتصنيف / إضافة بند

## 05.14 | المشتريات / إضافة بند (`52:10458`)
- Close: ON_CLICK>BACK
- Save line: ON_CLICK>NODE:NAVIGATE → 05.15 | المشتريات / المنتجات

## 05.15 | المشتريات / المنتجات (`52:10563`)
- Back: ON_CLICK>BACK
- Item / عصير برتقال: ON_CLICK>NODE:OVERLAY → 90.79 | واجهات بحاجة للتصنيف / تعديل بند
- Add item: ON_CLICK>NODE:NAVIGATE → 05.13 | المشتريات / اختيار المنتج
- Primary action: ON_CLICK>NODE:NAVIGATE → 05.16 | المشتريات / الدفع

## 05.16 | المشتريات / الدفع (`52:10709`)
- Back: ON_CLICK>BACK
- Primary action: ON_CLICK>NODE:NAVIGATE → 05.11 | المشتريات / تم اعتماد الشراء

## 05.17 | المشتريات / تفاصيل فاتورة شراء (`52:9803`)
- Back: ON_CLICK>BACK
- Options: ON_CLICK>NODE:OVERLAY → 90.77 | واجهات بحاجة للتصنيف / خيارات الفاتورة
- Secondary action: ON_CLICK>NODE:NAVIGATE → 06.10 | المرتجعات / اختيار الفاتورة
- Primary action: ON_CLICK>NODE:NAVIGATE → 05.05 | المشتريات / تسديد مستحق فاتورة

## 05.18 | المشتريات / تفاصيل تسديد شراء (`54:21994`)
- Button / back: ON_CLICK>BACK

## 05.19 | المشتريات / تعديل بند (`52:10608`)
- Close: ON_CLICK>BACK
- Save line: ON_CLICK>NODE:NAVIGATE → 05.15 | المشتريات / المنتجات

## 05.20 | المشتريات / خيارات الفاتورة (`52:10045`)
- Close: ON_CLICK>BACK
- Option / تسديد المستحق: ON_CLICK>NODE:NAVIGATE → 05.05 | المشتريات / تسديد مستحق فاتورة
- Option / عرض سجل التسديدات: ON_CLICK>NODE:NAVIGATE → 05.09 | المشتريات / سجل تسديدات الشراء
- Option / مرتجع شراء: ON_CLICK>NODE:NAVIGATE → 06.10 | المرتجعات / اختيار الفاتورة

## 06.01 | المرتجعات / المرتجعات (`27:1432`)
- مرتجع جديد: ON_CLICK>NODE:NAVIGATE → 06.24 | المرتجعات / النوع
- المشتريات: ON_CLICK>NODE:NAVIGATE → 05.01 | المشتريات / المشتريـات
- المبيعات: ON_CLICK>NODE:NAVIGATE → 03.01 | المبيعات والفواتير / المبيعات
- New exchange: ON_CLICK>NODE:NAVIGATE → 06.04 | المرتجعات / اختيار الفاتورة
- Return type filter: ON_CLICK>NODE:OVERLAY → 90.81 | واجهات بحاجة للتصنيف / فلتر نوع المرتجع
- Date filter: ON_CLICK>NODE:OVERLAY → 90.80 | واجهات بحاجة للتصنيف / فلتر التاريخ
- Return operation #87: ON_CLICK>NODE:NAVIGATE → 06.25 | المرتجعات / تفاصيل مرتجع
- المزيد: ON_CLICK>NODE:NAVIGATE → 09.03 | الإعدادات والمزيد / المزيد
- الديون: ON_CLICK>NODE:NAVIGATE → 07.01 | الديون / الديون
- المنتجات: ON_CLICK>NODE:NAVIGATE → 04.07 | المنتجات / المنتجـات
- الرئيسية: ON_CLICK>NODE:NAVIGATE → 01.01 | الرئيسية / V2

## 06.02 | المرتجعات / فلتر التاريخ (`51:8863`)
- Apply filter: ON_CLICK>NODE:NAVIGATE → 06.01 | المرتجعات / المرتجعات

## 06.03 | المرتجعات / فلتر نوع المرتجع (`51:9071`)
- Apply filter: ON_CLICK>NODE:NAVIGATE → 06.01 | المرتجعات / المرتجعات

## 06.04 | المرتجعات / اختيار الفاتورة (`51:9268`)
- Back: ON_CLICK>BACK
- Continue to return items: ON_CLICK>NODE:NAVIGATE → 06.05 | المرتجعات / المنتجات المرتجعة

## 06.05 | المرتجعات / المنتجات المرتجعة (`51:9325`)
- Back: ON_CLICK>BACK

## 06.06 | المرتجعات / تسوية الفرق (`51:9387`)
- Back: ON_CLICK>BACK
- Confirm exchange: ON_CLICK>NODE:NAVIGATE → 06.23 | المرتجعات / تم اعتماد المرتجع

## 06.07 | المرتجعات / اختيار الفاتورة (`52:10857`)
- Back: ON_CLICK>BACK
- Item / #1042 · بيع مباشر: ON_CLICK>NODE:NAVIGATE → 06.08 | المرتجعات / تحديد البنود
- No invoice: ON_CLICK>NODE:NAVIGATE → 06.13 | المرتجعات / البيانات
- Primary action: ON_CLICK>NODE:NAVIGATE → 06.08 | المرتجعات / تحديد البنود

## 06.08 | المرتجعات / تحديد البنود (`52:10907`)
- Back: ON_CLICK>BACK
- Primary action: ON_CLICK>NODE:NAVIGATE → 06.09 | المرتجعات / التسوية

## 06.09 | المرتجعات / التسوية (`52:10962`)
- Back: ON_CLICK>BACK
- Primary action: ON_CLICK>NODE:NAVIGATE → 06.23 | المرتجعات / تم اعتماد المرتجع

## 06.10 | المرتجعات / اختيار الفاتورة (`52:11013`)
- Back: ON_CLICK>BACK
- Item / #207 · توريد مشروبات: ON_CLICK>NODE:NAVIGATE → 06.11 | المرتجعات / تحديد البنود
- Primary action: ON_CLICK>NODE:NAVIGATE → 06.11 | المرتجعات / تحديد البنود

## 06.11 | المرتجعات / تحديد البنود (`52:11061`)
- Back: ON_CLICK>BACK
- Primary action: ON_CLICK>NODE:NAVIGATE → 06.12 | المرتجعات / التسوية

## 06.12 | المرتجعات / التسوية (`52:11111`)
- Back: ON_CLICK>BACK
- Primary action: ON_CLICK>NODE:NAVIGATE → 06.01 | المرتجعات / المرتجعات

## 06.13 | المرتجعات / البيانات (`52:11155`)
- Back: ON_CLICK>BACK
- Primary action: ON_CLICK>NODE:NAVIGATE → 06.14 | المرتجعات / التسوية

## 06.14 | المرتجعات / التسوية (`52:11213`)
- Back: ON_CLICK>BACK
- Primary action: ON_CLICK>NODE:NAVIGATE → 06.23 | المرتجعات / تم اعتماد المرتجع

## 06.15 | المرتجعات / اختيار المنتج البديل (`54:22115`)
- Button / back: ON_CLICK>BACK
- Action / اعتماد المنتج: ON_CLICK>NODE:NAVIGATE → 06.06 | المرتجعات / تسوية الفرق

## 06.16 | المرتجعات / رد فرق الاستبدال (`54:22157`)
- Button / back: ON_CLICK>BACK
- Action / اعتماد الاستبدال: ON_CLICK>NODE:NAVIGATE → 06.01 | المرتجعات / المرتجعات

## 06.17 | المرتجعات / استبدال دون فرق (`54:22195`)
- Button / back: ON_CLICK>BACK
- Action / اعتماد الاستبدال: ON_CLICK>NODE:NAVIGATE → 06.01 | المرتجعات / المرتجعات

## 06.18 | المرتجعات / تسوية فرق الاستبدال بالدين (`54:22227`)
- Button / back: ON_CLICK>BACK
- Action / اعتماد التسوية: ON_CLICK>NODE:NAVIGATE → 06.01 | المرتجعات / المرتجعات

## 06.19 | المرتجعات / تحديد الدفعة المرتجعة (`54:22268`)
- Button / back: ON_CLICK>BACK
- Action / حفظ الاختيار: ON_CLICK>BACK

## 06.20 | المرتجعات / حالة المنتج المرتجع (`54:22304`)
- Button / back: ON_CLICK>BACK
- Action / العودة إلى البنود: ON_CLICK>BACK

## 06.21 | المرتجعات / مراجعة تصحيح المرتجع (`54:22372`)
- Button / back: ON_CLICK>BACK
- Action / اعتماد التصحيح: ON_CLICK>NODE:NAVIGATE → 06.25 | المرتجعات / تفاصيل مرتجع

## 06.22 | المرتجعات / إلغاء المرتجع (`54:22406`)
- Back: ON_CLICK>NODE:NAVIGATE → 06.01 | المرتجعات / المرتجعات
- Options: ON_CLICK>NODE:NAVIGATE → 06.27 | المرتجعات / خيارات الفاتورة
- Primary action: ON_CLICK>NODE:NAVIGATE → 03.12 | المبيعات والفواتير / تفاصيل فاتورة بيع
- Button / close: ON_CLICK>BACK
- Action / تأكيد الإلغاء: ON_CLICK>NODE:NAVIGATE → 06.01 | المرتجعات / المرتجعات

## 06.23 | المرتجعات / تم اعتماد المرتجع (`54:22480`)
- Button / back: ON_CLICK>BACK
- Action / مرتجع جديد: ON_CLICK>NODE:NAVIGATE → 06.24 | المرتجعات / النوع

## 06.24 | المرتجعات / النوع (`52:10811`)
- Back: ON_CLICK>BACK
- Type / مرتجع بيع: ON_CLICK>NODE:NAVIGATE → 06.07 | المرتجعات / اختيار الفاتورة
- Type / مرتجع شراء: ON_CLICK>NODE:NAVIGATE → 06.10 | المرتجعات / اختيار الفاتورة
- Type / مرتجع مستقل: ON_CLICK>NODE:NAVIGATE → 06.13 | المرتجعات / البيانات

## 06.25 | المرتجعات / تفاصيل مرتجع (`52:9881`)
- Back: ON_CLICK>BACK
- Options: ON_CLICK>NODE:OVERLAY → 90.82 | واجهات بحاجة للتصنيف / خيارات الفاتورة
- Secondary action: ON_CLICK>NODE:NAVIGATE → 06.26 | المرتجعات / تعديل المرتجع
- Primary action: ON_CLICK>NODE:NAVIGATE → 03.12 | المبيعات والفواتير / تفاصيل فاتورة بيع

## 06.26 | المرتجعات / تعديل المرتجع (`54:22333`)
- Button / back: ON_CLICK>BACK
- Action / مراجعة التصحيح: ON_CLICK>NODE:NAVIGATE → 06.21 | المرتجعات / مراجعة تصحيح المرتجع

## 06.27 | المرتجعات / خيارات الفاتورة (`52:10128`)
- Close: ON_CLICK>BACK
- Option / تعديل المرتجع: ON_CLICK>NODE:NAVIGATE → 06.26 | المرتجعات / تعديل المرتجع
- Option / عرض الفاتورة الأصلية: ON_CLICK>NODE:NAVIGATE → 03.12 | المبيعات والفواتير / تفاصيل فاتورة بيع
- Option / إلغاء المرتجع: ON_CLICK>NODE:OVERLAY → 90.83 | واجهات بحاجة للتصنيف / إلغاء المرتجع

## 07.01 | الديون / الديون (`27:1661`)
- إضافة مدين: ON_CLICK>NODE:NAVIGATE → 90.110 | واجهات بحاجة للتصنيف / إضافة مدين
- Register payment: ON_CLICK>NODE:NAVIGATE → 90.111 | واجهات بحاجة للتصنيف / تفاصيل المدين
- Register debt: ON_CLICK>NODE:NAVIGATE → 90.111 | واجهات بحاجة للتصنيف / تفاصيل المدين
- Debtor / أبو سامر الحلبي: ON_CLICK>NODE:NAVIGATE → 90.111 | واجهات بحاجة للتصنيف / تفاصيل المدين
- المزيد: ON_CLICK>NODE:NAVIGATE → 09.03 | الإعدادات والمزيد / المزيد
- الفواتير: ON_CLICK>NODE:NAVIGATE → 03.01 | المبيعات والفواتير / المبيعات
- المنتجات: ON_CLICK>NODE:NAVIGATE → 04.07 | المنتجات / المنتجـات
- الرئيسية: ON_CLICK>NODE:NAVIGATE → 01.01 | الرئيسية / V2

## 07.02 | الديون / تسجيل دين (`29:2984`)
- Close sheet: ON_CLICK>BACK
- Confirm action: ON_CLICK>NODE:NAVIGATE → 90.111 | واجهات بحاجة للتصنيف / تفاصيل المدين

## 07.03 | الديون / تسجيل تسديد (`29:3169`)
- Close sheet: ON_CLICK>BACK
- Confirm action: ON_CLICK>NODE:NAVIGATE → 90.111 | واجهات بحاجة للتصنيف / تفاصيل المدين

## 07.04 | الديون / إعفاء من الدين (`29:3367`)
- Close sheet: ON_CLICK>BACK
- Confirm action: ON_CLICK>NODE:NAVIGATE → 90.111 | واجهات بحاجة للتصنيف / تفاصيل المدين

## 07.05 | الديون / تصحيح الدين (`54:22771`)
- Button / back: ON_CLICK>BACK
- Action / اعتماد التصحيح: ON_CLICK>NODE:NAVIGATE → 90.111 | واجهات بحاجة للتصنيف / تفاصيل المدين

## 07.06 | الديون / تصحيح التسديد (`54:22806`)
- Button / back: ON_CLICK>BACK
- Action / اعتماد التصحيح: ON_CLICK>NODE:NAVIGATE → 90.111 | واجهات بحاجة للتصنيف / تفاصيل المدين

## 07.07 | الديون / عكس حركة الدين (`54:22844`)
- Button / back: ON_CLICK>BACK
- Action / تأكيد العكس: ON_CLICK>NODE:NAVIGATE → 90.111 | واجهات بحاجة للتصنيف / تفاصيل المدين

## 07.08 | الديون / تسديد بالدولار (`54:22873`)
- Button / back: ON_CLICK>BACK
- Action / تأكيد التسديد: ON_CLICK>NODE:NAVIGATE → 90.111 | واجهات بحاجة للتصنيف / تفاصيل المدين

## 07.09 | الديون / تفاصيل حركة الدين (`54:22730`)
- Button / back: ON_CLICK>BACK
- Action / تصحيح التسديد: ON_CLICK>NODE:NAVIGATE → 07.06 | الديون / تصحيح التسديد
- Action / عكس الحركة: ON_CLICK>NODE:NAVIGATE → 07.07 | الديون / عكس حركة الدين

## 08.01 | التقارير / التقارير والإحصائيات (`53:13811`)
- Button / back: ON_CLICK>BACK
- Report period: ON_CLICK>NODE:NAVIGATE → 08.13 | التقارير / الفترة الزمنية
- Row / تقرير المبيعات: ON_CLICK>NODE:NAVIGATE → 08.02 | التقارير / تقرير المبيعات
- Row / الأرباح والخسائر: ON_CLICK>NODE:NAVIGATE → 08.03 | التقارير / الأرباح والخسائر
- Row / المشتريات: ON_CLICK>NODE:NAVIGATE → 08.04 | التقارير / تقرير المشتريات
- Row / المخزون: ON_CLICK>NODE:NAVIGATE → 08.05 | التقارير / تقرير المخزون
- Row / الديون والتسديدات: ON_CLICK>NODE:NAVIGATE → 08.06 | التقارير / تقرير الديون
- Row / المصروفات: ON_CLICK>NODE:NAVIGATE → 08.07 | التقارير / تقرير المصروفات
- Row / المرتجعات والاستبدال: ON_CLICK>NODE:NAVIGATE → 08.08 | التقارير / تقرير المرتجعات
- Row / السيولة والأرصدة: ON_CLICK>NODE:NAVIGATE → 08.09 | التقارير / تقرير السيولة
- Row / المنتجات الأكثر والأقل مبيعاً: ON_CLICK>NODE:NAVIGATE → 08.11 | التقارير / ترتيب المنتجات
- Row / إحصاءات التصنيفات: ON_CLICK>NODE:NAVIGATE → 08.16 | التقارير / إحصاءات التصنيفات
- Row / تقارير الجرد والتسويات: ON_CLICK>NODE:NAVIGATE → 08.10 | التقارير / تقرير الجرد

## 08.02 | التقارير / تقرير المبيعات (`53:13919`)
- Button / back: ON_CLICK>BACK
- Report period: ON_CLICK>NODE:NAVIGATE → 08.13 | التقارير / الفترة الزمنية
- Primary action: ON_CLICK>NODE:NAVIGATE → 08.14 | التقارير / تصدير التقرير

## 08.03 | التقارير / الأرباح والخسائر (`53:13990`)
- Button / back: ON_CLICK>BACK
- Report period: ON_CLICK>NODE:NAVIGATE → 08.13 | التقارير / الفترة الزمنية
- Primary action: ON_CLICK>NODE:NAVIGATE → 08.14 | التقارير / تصدير التقرير

## 08.04 | التقارير / تقرير المشتريات (`53:14050`)
- Button / back: ON_CLICK>BACK
- Report period: ON_CLICK>NODE:NAVIGATE → 08.13 | التقارير / الفترة الزمنية
- Primary action: ON_CLICK>NODE:NAVIGATE → 08.14 | التقارير / تصدير التقرير

## 08.05 | التقارير / تقرير المخزون (`53:14102`)
- Button / back: ON_CLICK>BACK
- Report period: ON_CLICK>NODE:NAVIGATE → 08.13 | التقارير / الفترة الزمنية
- Primary action: ON_CLICK>NODE:NAVIGATE → 08.14 | التقارير / تصدير التقرير

## 08.06 | التقارير / تقرير الديون (`53:14162`)
- Button / back: ON_CLICK>BACK
- Report period: ON_CLICK>NODE:NAVIGATE → 08.13 | التقارير / الفترة الزمنية
- Primary action: ON_CLICK>NODE:NAVIGATE → 08.14 | التقارير / تصدير التقرير

## 08.07 | التقارير / تقرير المصروفات (`53:14214`)
- Button / back: ON_CLICK>BACK
- Report period: ON_CLICK>NODE:NAVIGATE → 08.13 | التقارير / الفترة الزمنية
- Primary action: ON_CLICK>NODE:NAVIGATE → 08.14 | التقارير / تصدير التقرير

## 08.08 | التقارير / تقرير المرتجعات (`53:14269`)
- Button / back: ON_CLICK>BACK
- Report period: ON_CLICK>NODE:NAVIGATE → 08.13 | التقارير / الفترة الزمنية
- Primary action: ON_CLICK>NODE:NAVIGATE → 08.14 | التقارير / تصدير التقرير

## 08.09 | التقارير / تقرير السيولة (`53:14321`)
- Button / back: ON_CLICK>BACK
- Report period: ON_CLICK>NODE:NAVIGATE → 08.13 | التقارير / الفترة الزمنية
- Primary action: ON_CLICK>NODE:NAVIGATE → 08.14 | التقارير / تصدير التقرير

## 08.10 | التقارير / تقرير الجرد (`53:14378`)
- Button / back: ON_CLICK>BACK
- Report period: ON_CLICK>NODE:NAVIGATE → 08.13 | التقارير / الفترة الزمنية
- Primary action: ON_CLICK>NODE:NAVIGATE → 08.14 | التقارير / تصدير التقرير

## 08.11 | التقارير / ترتيب المنتجات (`53:14435`)
- Button / back: ON_CLICK>BACK
- Report period: ON_CLICK>NODE:NAVIGATE → 08.13 | التقارير / الفترة الزمنية
- Option / الأقل مبيعاً: ON_CLICK>NODE:NAVIGATE → 08.12 | التقارير / ترتيب المنتجات
- Primary action: ON_CLICK>NODE:NAVIGATE → 08.14 | التقارير / تصدير التقرير

## 08.12 | التقارير / ترتيب المنتجات (`53:14497`)
- Button / back: ON_CLICK>BACK
- Report period: ON_CLICK>NODE:NAVIGATE → 08.13 | التقارير / الفترة الزمنية
- Option / الأكثر مبيعاً: ON_CLICK>NODE:NAVIGATE → 08.11 | التقارير / ترتيب المنتجات
- Primary action: ON_CLICK>NODE:NAVIGATE → 08.14 | التقارير / تصدير التقرير

## 08.13 | التقارير / الفترة الزمنية (`53:14620`)
- Button / back: ON_CLICK>BACK
- Primary action: ON_CLICK>BACK

## 08.14 | التقارير / تصدير التقرير (`53:14681`)
- Button / back: ON_CLICK>BACK

## 08.15 | التقارير / تقرير المبيعات (`53:14721`)
- Button / back: ON_CLICK>BACK
- Report period: ON_CLICK>NODE:NAVIGATE → 08.13 | التقارير / الفترة الزمنية
- Action / تغيير الفترة: ON_CLICK>NODE:NAVIGATE → 08.13 | التقارير / الفترة الزمنية

## 08.16 | التقارير / إحصاءات التصنيفات (`53:14559`)
- Button / back: ON_CLICK>BACK
- Report period: ON_CLICK>NODE:NAVIGATE → 08.13 | التقارير / الفترة الزمنية
- Primary action: ON_CLICK>NODE:NAVIGATE → 08.14 | التقارير / تصدير التقرير

## 09.01 | الإعدادات والمزيد / تلقائي (`44:5984`)
- المزيد: ON_CLICK>NODE:NAVIGATE → 09.03 | الإعدادات والمزيد / المزيد
- الديون: ON_CLICK>NODE:NAVIGATE → 07.01 | الديون / الديون
- الفواتير: ON_CLICK>NODE:NAVIGATE → 03.01 | المبيعات والفواتير / المبيعات
- المنتجات: ON_CLICK>NODE:NAVIGATE → 04.07 | المنتجات / المنتجـات
- Manual mode: ON_CLICK>NODE:NAVIGATE → 09.02 | الإعدادات والمزيد / يدوي
- Save rate settings: ON_CLICK>BACK

## 09.02 | الإعدادات والمزيد / يدوي (`44:6146`)
- المزيد: ON_CLICK>NODE:NAVIGATE → 09.03 | الإعدادات والمزيد / المزيد
- الديون: ON_CLICK>NODE:NAVIGATE → 07.01 | الديون / الديون
- الفواتير: ON_CLICK>NODE:NAVIGATE → 03.01 | المبيعات والفواتير / المبيعات
- المنتجات: ON_CLICK>NODE:NAVIGATE → 04.07 | المنتجات / المنتجـات
- Automatic mode: ON_CLICK>NODE:NAVIGATE → 09.01 | الإعدادات والمزيد / تلقائي

## 09.03 | الإعدادات والمزيد / المزيد (`30:3630`)
- Shop profile card: ON_CLICK>NODE:NAVIGATE → 09.04 | الإعدادات والمزيد / بيانات المحل
- Cash and balances: ON_CLICK>NODE:NAVIGATE → 09.07 | الإعدادات والمزيد / الصندوق والأرصدة
- Expenses: ON_CLICK>NODE:NAVIGATE → 09.17 | الإعدادات والمزيد / المصروفات
- Inventory audit: ON_CLICK>NODE:NAVIGATE → 09.29 | الإعدادات والمزيد / الجرد
- Reports and statistics: ON_CLICK>NODE:NAVIGATE → 08.01 | التقارير / التقارير والإحصائيات
- Backup and restore: ON_CLICK>NODE:NAVIGATE → 09.48 | الإعدادات والمزيد / النسخ الاحتياطي
- Settings: ON_CLICK>NODE:NAVIGATE → 10.01 | النظام والترخيص / الإعدادات
- Application branding: ON_CLICK>NODE:NAVIGATE → 10.17 | النظام والترخيص / حول دكاني
- الديون: ON_CLICK>NODE:NAVIGATE → 07.01 | الديون / الديون
- الفواتير: ON_CLICK>NODE:NAVIGATE → 03.01 | المبيعات والفواتير / المبيعات
- المنتجات: ON_CLICK>NODE:NAVIGATE → 04.07 | المنتجات / المنتجـات
- الرئيسية: ON_CLICK>NODE:NAVIGATE → 01.01 | الرئيسية / V2

## 09.04 | الإعدادات والمزيد / بيانات المحل (`53:11907`)
- Button / back: ON_CLICK>BACK
- Row / تخصيص الفاتورة: ON_CLICK>NODE:NAVIGATE → 09.05 | الإعدادات والمزيد / تخصيص الفاتورة
- Primary action: ON_CLICK>NODE:NAVIGATE → 09.06 | الإعدادات والمزيد / تعديل بيانات المحل

## 09.05 | الإعدادات والمزيد / تخصيص الفاتورة (`53:11993`)
- Button / back: ON_CLICK>BACK
- Primary action: ON_CLICK>NODE:NAVIGATE → 09.04 | الإعدادات والمزيد / بيانات المحل

## 09.06 | الإعدادات والمزيد / تعديل بيانات المحل (`53:11958`)
- Button / back: ON_CLICK>BACK
- Primary action: ON_CLICK>NODE:NAVIGATE → 09.04 | الإعدادات والمزيد / بيانات المحل

## 09.07 | الإعدادات والمزيد / الصندوق والأرصدة (`53:12039`)
- Button / back: ON_CLICK>BACK
- Option / إيداع: ON_CLICK>NODE:NAVIGATE → 09.09 | الإعدادات والمزيد / إيداع أموال
- Option / سحب: ON_CLICK>NODE:NAVIGATE → 09.10 | الإعدادات والمزيد / سحب أموال
- Action / تحويل بين العملات: ON_CLICK>NODE:NAVIGATE → 09.11 | الإعدادات والمزيد / تحويل العملات
- Row / سجل الحركات: ON_CLICK>NODE:NAVIGATE → 09.08 | الإعدادات والمزيد / سجل حركات الصندوق
- Row / الأرصدة الافتتاحية: ON_CLICK>NODE:NAVIGATE → 09.13 | الإعدادات والمزيد / الأرصدة الافتتاحية
- Row / جرد الصندوق: ON_CLICK>NODE:NAVIGATE → 09.30 | الإعدادات والمزيد / جرد الصندوق

## 09.08 | الإعدادات والمزيد / سجل حركات الصندوق (`53:12101`)
- Button / back: ON_CLICK>BACK
- Row / إيداع فراطة: ON_CLICK>NODE:NAVIGATE → 09.16 | الإعدادات والمزيد / تفاصيل الحركة
- Row / تحويل عملة: ON_CLICK>NODE:NAVIGATE → 09.12 | الإعدادات والمزيد / سجل تحويل العملات

## 09.09 | الإعدادات والمزيد / إيداع أموال (`53:12213`)
- Button / back: ON_CLICK>BACK
- Primary action: ON_CLICK>NODE:NAVIGATE → 09.07 | الإعدادات والمزيد / الصندوق والأرصدة

## 09.10 | الإعدادات والمزيد / سحب أموال (`53:12265`)
- Button / back: ON_CLICK>BACK
- Primary action: ON_CLICK>NODE:NAVIGATE → 09.07 | الإعدادات والمزيد / الصندوق والأرصدة

## 09.11 | الإعدادات والمزيد / تحويل العملات (`53:12317`)
- Button / back: ON_CLICK>BACK
- Primary action: ON_CLICK>NODE:NAVIGATE → 09.12 | الإعدادات والمزيد / سجل تحويل العملات

## 09.12 | الإعدادات والمزيد / سجل تحويل العملات (`53:12366`)
- Button / back: ON_CLICK>BACK

## 09.13 | الإعدادات والمزيد / الأرصدة الافتتاحية (`53:12407`)
- Button / back: ON_CLICK>BACK
- Primary action: ON_CLICK>NODE:NAVIGATE → 09.07 | الإعدادات والمزيد / الصندوق والأرصدة

## 09.14 | الإعدادات والمزيد / تصحيح حركة مالية (`53:12446`)
- Button / back: ON_CLICK>BACK
- Primary action: ON_CLICK>NODE:NAVIGATE → 09.08 | الإعدادات والمزيد / سجل حركات الصندوق

## 09.15 | الإعدادات والمزيد / إلغاء الحركة المالية (`53:16003`)
- Button / back: ON_CLICK>BACK
- Primary action: ON_CLICK>NODE:NAVIGATE → 09.08 | الإعدادات والمزيد / سجل حركات الصندوق

## 09.16 | الإعدادات والمزيد / تفاصيل الحركة (`53:12164`)
- Button / back: ON_CLICK>BACK
- Action / تصحيح الحركة: ON_CLICK>NODE:NAVIGATE → 09.14 | الإعدادات والمزيد / تصحيح حركة مالية
- Action / إلغاء الحركة: ON_CLICK>NODE:NAVIGATE → 09.15 | الإعدادات والمزيد / إلغاء الحركة المالية

## 09.17 | الإعدادات والمزيد / المصروفات (`53:12488`)
- Button / back: ON_CLICK>BACK
- Option / شخصية: ON_CLICK>NODE:NAVIGATE → 09.18 | الإعدادات والمزيد / المصروفات
- Action / تصفية المصروفات: ON_CLICK>NODE:NAVIGATE → 09.19 | الإعدادات والمزيد / تصفية المصروفات
- Row / أجور النقل: ON_CLICK>NODE:NAVIGATE → 09.26 | الإعدادات والمزيد / تفاصيل المصروف
- Primary action: ON_CLICK>NODE:NAVIGATE → 09.23 | الإعدادات والمزيد / مصروف جديد

## 09.18 | الإعدادات والمزيد / المصروفات (`53:12555`)
- Button / back: ON_CLICK>BACK
- Option / مصروفات المحل: ON_CLICK>NODE:NAVIGATE → 09.17 | الإعدادات والمزيد / المصروفات
- Action / تصفية المصروفات: ON_CLICK>NODE:NAVIGATE → 09.19 | الإعدادات والمزيد / تصفية المصروفات
- Primary action: ON_CLICK>NODE:NAVIGATE → 09.24 | الإعدادات والمزيد / مصروف جديد

## 09.19 | الإعدادات والمزيد / تصفية المصروفات (`53:12855`)
- Button / back: ON_CLICK>BACK
- Primary action: ON_CLICK>BACK

## 09.20 | الإعدادات والمزيد / إلغاء المصروف (`53:13018`)
- Button / back: ON_CLICK>BACK
- Primary action: ON_CLICK>NODE:NAVIGATE → 09.17 | الإعدادات والمزيد / المصروفات

## 09.21 | الإعدادات والمزيد / تصنيفات المصروفات (`53:12912`)
- Button / back: ON_CLICK>BACK
- Option / شخصية: ON_CLICK>NODE:NAVIGATE → 09.22 | الإعدادات والمزيد / التصنيفات الشخصية
- Primary action: ON_CLICK>NODE:NAVIGATE → 09.25 | الإعدادات والمزيد / تصنيف مصروف جديد

## 09.22 | الإعدادات والمزيد / التصنيفات الشخصية (`54:23072`)
- Button / back: ON_CLICK>BACK
- Row / المواصلات: ON_CLICK>NODE:NAVIGATE → 09.28 | الإعدادات والمزيد / تعديل تصنيف المصروف
- Action / تصنيف جديد: ON_CLICK>NODE:NAVIGATE → 09.25 | الإعدادات والمزيد / تصنيف مصروف جديد

## 09.23 | الإعدادات والمزيد / مصروف جديد (`53:12618`)
- Button / back: ON_CLICK>BACK
- Option / شخصي: ON_CLICK>NODE:NAVIGATE → 09.24 | الإعدادات والمزيد / مصروف جديد
- Input / التصنيف: ON_CLICK>NODE:NAVIGATE → 09.21 | الإعدادات والمزيد / تصنيفات المصروفات
- Primary action: ON_CLICK>NODE:NAVIGATE → 09.17 | الإعدادات والمزيد / المصروفات

## 09.24 | الإعدادات والمزيد / مصروف جديد (`53:12683`)
- Button / back: ON_CLICK>BACK
- Option / مصروف محل: ON_CLICK>NODE:NAVIGATE → 09.23 | الإعدادات والمزيد / مصروف جديد
- Input / التصنيف: ON_CLICK>NODE:NAVIGATE → 09.22 | الإعدادات والمزيد / التصنيفات الشخصية
- Primary action: ON_CLICK>NODE:NAVIGATE → 09.18 | الإعدادات والمزيد / المصروفات

## 09.25 | الإعدادات والمزيد / تصنيف مصروف جديد (`53:12987`)
- Button / back: ON_CLICK>BACK
- Primary action: ON_CLICK>NODE:NAVIGATE → 09.21 | الإعدادات والمزيد / تصنيفات المصروفات

## 09.26 | الإعدادات والمزيد / تفاصيل المصروف (`53:12748`)
- Button / back: ON_CLICK>BACK
- Action / إلغاء المصروف: ON_CLICK>NODE:NAVIGATE → 09.20 | الإعدادات والمزيد / إلغاء المصروف
- Primary action: ON_CLICK>NODE:NAVIGATE → 09.27 | الإعدادات والمزيد / تعديل المصروف

## 09.27 | الإعدادات والمزيد / تعديل المصروف (`53:12797`)
- Button / back: ON_CLICK>BACK
- Primary action: ON_CLICK>NODE:NAVIGATE → 09.17 | الإعدادات والمزيد / المصروفات

## 09.28 | الإعدادات والمزيد / تعديل تصنيف المصروف (`54:23122`)
- Button / back: ON_CLICK>BACK
- Action / حفظ التصنيف: ON_CLICK>BACK

## 09.29 | الإعدادات والمزيد / الجرد (`53:13053`)
- Button / back: ON_CLICK>BACK
- Row / جرد الصندوق: ON_CLICK>NODE:NAVIGATE → 09.30 | الإعدادات والمزيد / جرد الصندوق
- Row / جرد المنتجات: ON_CLICK>NODE:NAVIGATE → 09.34 | الإعدادات والمزيد / جرد المنتجات
- Row / جلسة جرد معلقة: ON_CLICK>NODE:NAVIGATE → 09.38 | الإعدادات والمزيد / جلسات الجرد المعلقة
- Row / سجل الجرد المالي: ON_CLICK>NODE:NAVIGATE → 09.33 | الإعدادات والمزيد / سجل الجرد المالي
- Row / سجل جرد المنتجات: ON_CLICK>NODE:NAVIGATE → 09.39 | الإعدادات والمزيد / سجل جرد المنتجات
- Row / أيام العمل: ON_CLICK>NODE:NAVIGATE → 09.40 | الإعدادات والمزيد / أيام العمل

## 09.30 | الإعدادات والمزيد / جرد الصندوق (`53:13118`)
- Button / back: ON_CLICK>BACK
- Primary action: ON_CLICK>NODE:NAVIGATE → 09.31 | الإعدادات والمزيد / مراجعة الجرد المالي

## 09.31 | الإعدادات والمزيد / مراجعة الجرد المالي (`53:13165`)
- Button / back: ON_CLICK>BACK
- Primary action: ON_CLICK>NODE:NAVIGATE → 09.32 | الإعدادات والمزيد / تم اعتماد الجرد

## 09.32 | الإعدادات والمزيد / تم اعتماد الجرد (`53:13225`)
- Button / back: ON_CLICK>BACK
- Primary action: ON_CLICK>NODE:NAVIGATE → 09.33 | الإعدادات والمزيد / سجل الجرد المالي

## 09.33 | الإعدادات والمزيد / سجل الجرد المالي (`53:13266`)
- Button / back: ON_CLICK>BACK
- Row / جرد #A-012: ON_CLICK>NODE:NAVIGATE → 09.45 | الإعدادات والمزيد / تفاصيل الجرد المالي

## 09.34 | الإعدادات والمزيد / جرد المنتجات (`53:13357`)
- Button / back: ON_CLICK>BACK
- Primary action: ON_CLICK>NODE:NAVIGATE → 09.35 | الإعدادات والمزيد / عد المنتجات

## 09.35 | الإعدادات والمزيد / عد المنتجات (`53:13402`)
- Button / back: ON_CLICK>BACK
- Row / مياه معدنية: ON_CLICK>NODE:NAVIGATE → 09.36 | الإعدادات والمزيد / عد كمية المنتج
- Action / تعليق الجلسة: ON_CLICK>NODE:NAVIGATE → 09.38 | الإعدادات والمزيد / جلسات الجرد المعلقة
- Primary action: ON_CLICK>NODE:NAVIGATE → 09.37 | الإعدادات والمزيد / مراجعة جرد المنتجات

## 09.36 | الإعدادات والمزيد / عد كمية المنتج (`53:13458`)
- Button / back: ON_CLICK>BACK
- Primary action: ON_CLICK>NODE:NAVIGATE → 09.35 | الإعدادات والمزيد / عد المنتجات

## 09.37 | الإعدادات والمزيد / مراجعة جرد المنتجات (`53:13505`)
- Button / back: ON_CLICK>BACK
- Primary action: ON_CLICK>NODE:NAVIGATE → 09.42 | الإعدادات والمزيد / تم اعتماد الجرد

## 09.38 | الإعدادات والمزيد / جلسات الجرد المعلقة (`53:13554`)
- Button / back: ON_CLICK>BACK
- Action / استئناف الجرد: ON_CLICK>NODE:NAVIGATE → 09.35 | الإعدادات والمزيد / عد المنتجات
- Action / إلغاء الجلسة: ON_CLICK>NODE:NAVIGATE → 09.29 | الإعدادات والمزيد / الجرد

## 09.39 | الإعدادات والمزيد / سجل جرد المنتجات (`53:13582`)
- Button / back: ON_CLICK>BACK
- Row / جرد الأغذية: ON_CLICK>NODE:NAVIGATE → 09.46 | الإعدادات والمزيد / تفاصيل جرد المنتجات

## 09.40 | الإعدادات والمزيد / أيام العمل (`53:13669`)
- Button / back: ON_CLICK>BACK
- Row / 10 ديسمبر: ON_CLICK>NODE:NAVIGATE → 09.47 | الإعدادات والمزيد / تفاصيل يوم العمل

## 09.41 | الإعدادات والمزيد / تصحيح الجرد (`53:13770`)
- Button / back: ON_CLICK>BACK
- Primary action: ON_CLICK>NODE:NAVIGATE → 09.33 | الإعدادات والمزيد / سجل الجرد المالي

## 09.42 | الإعدادات والمزيد / تم اعتماد الجرد (`53:16038`)
- Button / back: ON_CLICK>BACK
- Primary action: ON_CLICK>NODE:NAVIGATE → 09.39 | الإعدادات والمزيد / سجل جرد المنتجات

## 09.43 | الإعدادات والمزيد / إعادة فتح يوم العمل (`53:16079`)
- Button / back: ON_CLICK>BACK
- Primary action: ON_CLICK>NODE:NAVIGATE → 09.40 | الإعدادات والمزيد / أيام العمل

## 09.44 | الإعدادات والمزيد / تصحيح جرد المنتجات (`54:23034`)
- Button / back: ON_CLICK>BACK
- Action / اعتماد التصحيح: ON_CLICK>NODE:NAVIGATE → 09.39 | الإعدادات والمزيد / سجل جرد المنتجات

## 09.45 | الإعدادات والمزيد / تفاصيل الجرد المالي (`53:13305`)
- Button / back: ON_CLICK>BACK
- Primary action: ON_CLICK>NODE:NAVIGATE → 09.41 | الإعدادات والمزيد / تصحيح الجرد

## 09.46 | الإعدادات والمزيد / تفاصيل جرد المنتجات (`53:13621`)
- Button / back: ON_CLICK>BACK
- Primary action: ON_CLICK>NODE:NAVIGATE → 09.44 | الإعدادات والمزيد / تصحيح جرد المنتجات

## 09.47 | الإعدادات والمزيد / تفاصيل يوم العمل (`53:13716`)
- Button / back: ON_CLICK>BACK
- Primary action: ON_CLICK>NODE:NAVIGATE → 09.43 | الإعدادات والمزيد / إعادة فتح يوم العمل

## 09.48 | الإعدادات والمزيد / النسخ الاحتياطي (`53:14761`)
- Button / back: ON_CLICK>BACK
- Row / تصدير نسخة: ON_CLICK>NODE:NAVIGATE → 09.59 | الإعدادات والمزيد / تفاصيل النسخة الاحتياطية
- Row / استعادة البيانات: ON_CLICK>NODE:NAVIGATE → 09.52 | الإعدادات والمزيد / استعادة البيانات
- Row / سجل النسخ: ON_CLICK>NODE:NAVIGATE → 09.50 | الإعدادات والمزيد / سجل النسخ الاحتياطية
- Row / النسخ التلقائي: ON_CLICK>NODE:NAVIGATE → 09.51 | الإعدادات والمزيد / النسخ التلقائي
- Primary action: ON_CLICK>NODE:NAVIGATE → 09.58 | الإعدادات والمزيد / إنشاء نسخة احتياطية

## 09.49 | الإعدادات والمزيد / نجح النسخ الاحتياطي (`53:14859`)
- Button / back: ON_CLICK>BACK
- Action / عرض سجل النسخ: ON_CLICK>NODE:NAVIGATE → 09.50 | الإعدادات والمزيد / سجل النسخ الاحتياطية
- Primary action: ON_CLICK>NODE:NAVIGATE → 09.59 | الإعدادات والمزيد / تفاصيل النسخة الاحتياطية

## 09.50 | الإعدادات والمزيد / سجل النسخ الاحتياطية (`53:14901`)
- Button / back: ON_CLICK>BACK
- Row / 11 ديسمبر · 03:00: ON_CLICK>NODE:NAVIGATE → 09.59 | الإعدادات والمزيد / تفاصيل النسخة الاحتياطية

## 09.51 | الإعدادات والمزيد / النسخ التلقائي (`53:14943`)
- Button / back: ON_CLICK>BACK
- Primary action: ON_CLICK>NODE:NAVIGATE → 09.48 | الإعدادات والمزيد / النسخ الاحتياطي

## 09.52 | الإعدادات والمزيد / استعادة البيانات (`53:14982`)
- Button / back: ON_CLICK>BACK
- Action / استعراض الملفات: ON_CLICK>NODE:NAVIGATE → 09.53 | الإعدادات والمزيد / مراجعة النسخة
- Primary action: ON_CLICK>NODE:NAVIGATE → 09.53 | الإعدادات والمزيد / مراجعة النسخة

## 09.53 | الإعدادات والمزيد / مراجعة النسخة (`53:15019`)
- Button / back: ON_CLICK>BACK
- Primary action: ON_CLICK>NODE:NAVIGATE → 09.54 | الإعدادات والمزيد / استعادة البيانات

## 09.54 | الإعدادات والمزيد / استعادة البيانات (`53:15064`)
- 09.54 | الإعدادات والمزيد / استعادة البيانات: AFTER_TIMEOUT>NODE:NAVIGATE → 09.55 | الإعدادات والمزيد / تمت الاستعادة
- Button / back: ON_CLICK>BACK

## 09.55 | الإعدادات والمزيد / تمت الاستعادة (`53:15106`)
- Button / back: ON_CLICK>BACK
- Primary action: ON_CLICK>NODE:NAVIGATE → 01.01 | الرئيسية / V2

## 09.56 | الإعدادات والمزيد / فشل النسخ الاحتياطي (`53:15139`)
- Button / back: ON_CLICK>BACK
- Primary action: ON_CLICK>NODE:NAVIGATE → 09.58 | الإعدادات والمزيد / إنشاء نسخة احتياطية

## 09.57 | الإعدادات والمزيد / تعذر استعادة النسخة (`53:15177`)
- Button / back: ON_CLICK>BACK
- Primary action: ON_CLICK>NODE:NAVIGATE → 09.52 | الإعدادات والمزيد / استعادة البيانات

## 09.58 | الإعدادات والمزيد / إنشاء نسخة احتياطية (`53:14818`)
- Button / back: ON_CLICK>BACK
- Primary action: ON_CLICK>NODE:NAVIGATE → 09.49 | الإعدادات والمزيد / نجح النسخ الاحتياطي

## 09.59 | الإعدادات والمزيد / تفاصيل النسخة الاحتياطية (`54:23152`)
- Button / back: ON_CLICK>BACK

## 10.01 | النظام والترخيص / الإعدادات (`53:15210`)
- Button / back: ON_CLICK>BACK
- Row / إعدادات البيع: ON_CLICK>NODE:NAVIGATE → 10.02 | النظام والترخيص / إعدادات البيع
- Row / إعدادات الباركود: ON_CLICK>NODE:NAVIGATE → 10.03 | النظام والترخيص / إعدادات الباركود
- Row / العملات وسعر الصرف: ON_CLICK>NODE:NAVIGATE → 10.04 | النظام والترخيص / العملات وسعر الصرف
- Row / المخزون والصلاحية: ON_CLICK>NODE:NAVIGATE → 10.06 | النظام والترخيص / إعدادات المخزون
- Row / الدوام والجرد: ON_CLICK>NODE:NAVIGATE → 10.07 | النظام والترخيص / الدوام والجرد
- Row / المظهر: ON_CLICK>NODE:NAVIGATE → 10.08 | النظام والترخيص / المظهر
- Row / الإشعارات: ON_CLICK>NODE:NAVIGATE → 10.09 | النظام والترخيص / إعدادات الإشعارات
- Row / النسخ الاحتياطي: ON_CLICK>NODE:NAVIGATE → 09.48 | الإعدادات والمزيد / النسخ الاحتياطي
- Row / الترخيص والتفعيل: ON_CLICK>NODE:NAVIGATE → 10.10 | النظام والترخيص / الترخيص والتفعيل
- Row / تحديث التطبيق: ON_CLICK>NODE:NAVIGATE → 10.16 | النظام والترخيص / تحديث التطبيق
- Row / حول دكاني والدعم: ON_CLICK>NODE:NAVIGATE → 10.17 | النظام والترخيص / حول دكاني

## 10.02 | النظام والترخيص / إعدادات البيع (`53:15296`)
- Button / back: ON_CLICK>BACK
- Primary action: ON_CLICK>NODE:NAVIGATE → 10.01 | النظام والترخيص / الإعدادات

## 10.03 | النظام والترخيص / إعدادات الباركود (`53:15349`)
- Button / back: ON_CLICK>BACK
- Primary action: ON_CLICK>NODE:NAVIGATE → 10.01 | النظام والترخيص / الإعدادات

## 10.04 | النظام والترخيص / العملات وسعر الصرف (`53:15390`)
- Button / back: ON_CLICK>BACK
- Row / إعدادات سعر الصرف اليدوي: ON_CLICK>NODE:NAVIGATE → 10.05 | النظام والترخيص / سعر الصرف اليدوي
- Primary action: ON_CLICK>NODE:NAVIGATE → 10.01 | النظام والترخيص / الإعدادات

## 10.05 | النظام والترخيص / سعر الصرف اليدوي (`53:15439`)
- Button / back: ON_CLICK>BACK
- Primary action: ON_CLICK>NODE:NAVIGATE → 10.04 | النظام والترخيص / العملات وسعر الصرف

## 10.06 | النظام والترخيص / إعدادات المخزون (`53:15470`)
- Button / back: ON_CLICK>BACK
- Primary action: ON_CLICK>NODE:NAVIGATE → 10.01 | النظام والترخيص / الإعدادات

## 10.07 | النظام والترخيص / الدوام والجرد (`53:15506`)
- Button / back: ON_CLICK>BACK
- Primary action: ON_CLICK>NODE:NAVIGATE → 10.01 | النظام والترخيص / الإعدادات

## 10.08 | النظام والترخيص / المظهر (`53:15548`)
- Button / back: ON_CLICK>BACK
- Option / داكن: ON_CLICK>NODE:NAVIGATE → 90.117 | واجهات بحاجة للتصنيف / Dark
- Primary action: ON_CLICK>NODE:NAVIGATE → 10.01 | النظام والترخيص / الإعدادات

## 10.09 | النظام والترخيص / إعدادات الإشعارات (`53:15597`)
- Button / back: ON_CLICK>BACK
- Primary action: ON_CLICK>NODE:NAVIGATE → 10.01 | النظام والترخيص / الإعدادات

## 10.10 | النظام والترخيص / الترخيص والتفعيل (`53:15636`)
- Button / back: ON_CLICK>BACK
- Row / طريقة التفعيل: ON_CLICK>NODE:NAVIGATE → 10.11 | النظام والترخيص / طلب تفعيل دكاني
- Primary action: ON_CLICK>NODE:NAVIGATE → 10.11 | النظام والترخيص / طلب تفعيل دكاني

## 10.11 | النظام والترخيص / طلب تفعيل دكاني (`53:15682`)
- Button / back: ON_CLICK>BACK
- Primary action: ON_CLICK>NODE:NAVIGATE → 10.20 | النظام والترخيص / تم تفعيل دكاني

## 10.12 | النظام والترخيص / الترخيص والتفعيل (`53:15721`)
- Button / back: ON_CLICK>BACK
- Row / نقل الترخيص إلى جهاز آخر: ON_CLICK>NODE:NAVIGATE → 10.15 | النظام والترخيص / نقل الترخيص

## 10.13 | النظام والترخيص / انتهت الفترة التجريبية (`53:15765`)
- Button / back: ON_CLICK>BACK
- Row / النسخ الاحتياطي: ON_CLICK>NODE:NAVIGATE → 09.48 | الإعدادات والمزيد / النسخ الاحتياطي
- Row / عرض التقارير: ON_CLICK>NODE:NAVIGATE → 08.01 | التقارير / التقارير والإحصائيات
- Primary action: ON_CLICK>NODE:NAVIGATE → 10.11 | النظام والترخيص / طلب تفعيل دكاني

## 10.14 | النظام والترخيص / تعذر التفعيل (`53:15809`)
- Button / back: ON_CLICK>BACK
- Primary action: ON_CLICK>NODE:NAVIGATE → 10.11 | النظام والترخيص / طلب تفعيل دكاني

## 10.15 | النظام والترخيص / نقل الترخيص (`53:15843`)
- Button / back: ON_CLICK>BACK
- Row / إنشاء نسخة احتياطية: ON_CLICK>NODE:NAVIGATE → 09.58 | الإعدادات والمزيد / إنشاء نسخة احتياطية

## 10.16 | النظام والترخيص / تحديث التطبيق (`53:15876`)
- Button / back: ON_CLICK>BACK
- Action / النسخ الاحتياطي: ON_CLICK>NODE:NAVIGATE → 09.48 | الإعدادات والمزيد / النسخ الاحتياطي
- Action / التواصل مع الدعم: ON_CLICK>NODE:NAVIGATE → 10.18 | النظام والترخيص / الدعم والمساعدة

## 10.17 | النظام والترخيص / حول دكاني (`53:15915`)
- Button / back: ON_CLICK>BACK
- Row / الدعم والمساعدة: ON_CLICK>NODE:NAVIGATE → 10.18 | النظام والترخيص / الدعم والمساعدة

## 10.18 | النظام والترخيص / الدعم والمساعدة (`53:15961`)
- Button / back: ON_CLICK>BACK

## 10.19 | النظام والترخيص / سعر الصرف غير متوفر (`54:23187`)
- Button / back: ON_CLICK>BACK
- Action / حفظ السعر اليدوي: ON_CLICK>NODE:NAVIGATE → 10.04 | النظام والترخيص / العملات وسعر الصرف

## 10.20 | النظام والترخيص / تم تفعيل دكاني (`54:23214`)
- Button / back: ON_CLICK>BACK
- Action / متابعة الاستخدام: ON_CLICK>NODE:NAVIGATE → 10.12 | النظام والترخيص / الترخيص والتفعيل

## 90.01 | واجهات بحاجة للتصنيف / شاشة البداية (`56:25879`)
- 90.01 | واجهات بحاجة للتصنيف / شاشة البداية: AFTER_TIMEOUT>NODE:NAVIGATE → 90.02 | واجهات بحاجة للتصنيف / الترحيب

## 90.02 | واجهات بحاجة للتصنيف / الترحيب (`56:25893`)
- Action / إنشاء محل جديد: ON_CLICK>NODE:NAVIGATE → 90.03 | واجهات بحاجة للتصنيف / بيانات محلك
- Action / استعادة نسخة سابقة: ON_CLICK>NODE:NAVIGATE → 90.11 | واجهات بحاجة للتصنيف / استعادة محل سابق

## 90.03 | واجهات بحاجة للتصنيف / بيانات محلك (`56:25918`)
- Back: ON_CLICK>BACK
- Input / اسم المحل *: ON_CLICK>NODE:NAVIGATE → 90.05 | واجهات بحاجة للتصنيف / بيانات محلك

## 90.04 | واجهات بحاجة للتصنيف / بيانات محلك (`56:25955`)
- Back: ON_CLICK>BACK
- Input / اسم المحل *: ON_CLICK>NODE:NAVIGATE → 90.05 | واجهات بحاجة للتصنيف / بيانات محلك

## 90.05 | واجهات بحاجة للتصنيف / بيانات محلك (`56:25993`)
- Back: ON_CLICK>BACK
- Action / متابعة: ON_CLICK>NODE:NAVIGATE → 90.06 | واجهات بحاجة للتصنيف / إعدادات البيع

## 90.06 | واجهات بحاجة للتصنيف / إعدادات البيع (`56:26030`)
- Back: ON_CLICK>BACK
- Action / الليرة والدولار: ON_CLICK>NODE:NAVIGATE → 90.07 | واجهات بحاجة للتصنيف / إعدادات البيع
- Action / إكمال الإعداد: ON_CLICK>NODE:NAVIGATE → 90.10 | واجهات بحاجة للتصنيف / اكتمل إعداد المحل

## 90.07 | واجهات بحاجة للتصنيف / إعدادات البيع (`56:26097`)
- Back: ON_CLICK>BACK
- Action / الليرة فقط: ON_CLICK>NODE:NAVIGATE → 90.06 | واجهات بحاجة للتصنيف / إعدادات البيع
- Action / يدوي: ON_CLICK>NODE:NAVIGATE → 90.08 | واجهات بحاجة للتصنيف / إعدادات البيع
- Action / إكمال الإعداد: ON_CLICK>NODE:NAVIGATE → 90.10 | واجهات بحاجة للتصنيف / اكتمل إعداد المحل

## 90.08 | واجهات بحاجة للتصنيف / إعدادات البيع (`56:26171`)
- Back: ON_CLICK>BACK
- Action / الليرة فقط: ON_CLICK>NODE:NAVIGATE → 90.06 | واجهات بحاجة للتصنيف / إعدادات البيع
- Action / تلقائي: ON_CLICK>NODE:NAVIGATE → 90.07 | واجهات بحاجة للتصنيف / إعدادات البيع
- Action / إكمال الإعداد: ON_CLICK>NODE:NAVIGATE → 90.10 | واجهات بحاجة للتصنيف / اكتمل إعداد المحل

## 90.09 | واجهات بحاجة للتصنيف / أكمل إعداد محلك (`56:26246`)
- Action / متابعة الإعداد: ON_CLICK>NODE:NAVIGATE → 90.05 | واجهات بحاجة للتصنيف / بيانات محلك
- Action / العودة إلى الترحيب: ON_CLICK>NODE:NAVIGATE → 90.02 | واجهات بحاجة للتصنيف / الترحيب

## 90.10 | واجهات بحاجة للتصنيف / اكتمل إعداد المحل (`56:26267`)
- Action / ابدأ باستخدام دكاني: ON_CLICK>NODE:NAVIGATE → 01.01 | الرئيسية / V2

## 90.11 | واجهات بحاجة للتصنيف / استعادة محل سابق (`56:26296`)
- Back: ON_CLICK>BACK
- Action / اختيار ملف النسخة: ON_CLICK>NODE:NAVIGATE → 90.13 | واجهات بحاجة للتصنيف / مراجعة النسخة
- Action / نقل الترخيص: ON_CLICK>NODE:NAVIGATE → 90.12 | واجهات بحاجة للتصنيف / نقل الترخيص

## 90.12 | واجهات بحاجة للتصنيف / نقل الترخيص (`56:26327`)
- Back: ON_CLICK>BACK
- Action / استيراد ملف الترخيص: ON_CLICK>NODE:NAVIGATE → 90.13 | واجهات بحاجة للتصنيف / مراجعة النسخة

## 90.13 | واجهات بحاجة للتصنيف / مراجعة النسخة (`56:26356`)
- Back: ON_CLICK>BACK
- Action / تأكيد الاستعادة: ON_CLICK>NODE:NAVIGATE → 90.14 | واجهات بحاجة للتصنيف / جاري الاستعادة
- Action / اختيار ملف آخر: ON_CLICK>NODE:NAVIGATE → 90.11 | واجهات بحاجة للتصنيف / استعادة محل سابق

## 90.14 | واجهات بحاجة للتصنيف / جاري الاستعادة (`56:26397`)
- 90.14 | واجهات بحاجة للتصنيف / جاري الاستعادة: AFTER_TIMEOUT>NODE:NAVIGATE → 90.15 | واجهات بحاجة للتصنيف / أهلاً بعودتك!

## 90.15 | واجهات بحاجة للتصنيف / أهلاً بعودتك! (`56:26429`)
- Action / الدخول إلى دكاني: ON_CLICK>NODE:NAVIGATE → 01.01 | الرئيسية / V2

## 90.16 | واجهات بحاجة للتصنيف / تعذر قراءة النسخة (`56:26448`)
- Action / اختيار ملف آخر: ON_CLICK>NODE:NAVIGATE → 90.11 | واجهات بحاجة للتصنيف / استعادة محل سابق
- Action / العودة إلى الترحيب: ON_CLICK>NODE:NAVIGATE → 90.02 | واجهات بحاجة للتصنيف / الترحيب

## 90.17 | واجهات بحاجة للتصنيف / لم تكتمل الاستعادة (`56:26469`)
- Action / إعادة المحاولة: ON_CLICK>NODE:NAVIGATE → 90.13 | واجهات بحاجة للتصنيف / مراجعة النسخة
- Action / العودة إلى الترحيب: ON_CLICK>NODE:NAVIGATE → 90.02 | واجهات بحاجة للتصنيف / الترحيب

## 90.18 | واجهات بحاجة للتصنيف / لا توجد منتجات بعد (`56:26490`)
- Back: ON_CLICK>BACK
- Action / إضافة منتج: ON_CLICK>NODE:NAVIGATE → 04.14 | المنتجات / إضافة منتج

## 90.19 | واجهات بحاجة للتصنيف / لا توجد فواتير بعد (`56:26513`)
- Back: ON_CLICK>BACK

## 90.20 | واجهات بحاجة للتصنيف / لا توجد إشعارات (`56:26533`)
- Back: ON_CLICK>BACK

## 90.21 | واجهات بحاجة للتصنيف / لم نجد نتائج (`56:26553`)
- Back: ON_CLICK>BACK
- Action / إعادة البحث: ON_CLICK>BACK

## 90.22 | واجهات بحاجة للتصنيف / لا توجد نتائج مطابقة (`56:26576`)
- Back: ON_CLICK>BACK
- Action / إعادة ضبط الفلاتر: ON_CLICK>BACK

## 90.24 | واجهات بحاجة للتصنيف / تعذر إكمال العملية (`56:26684`)
- Action / إعادة المحاولة: ON_CLICK>BACK

## 90.25 | واجهات بحاجة للتصنيف / مساحة التخزين غير كافية (`56:26705`)
- Action / إعادة المحاولة: ON_CLICK>BACK

## 90.26 | واجهات بحاجة للتصنيف / تعذر تحديث سعر الصرف (`56:26726`)
- Action / متابعة: ON_CLICK>BACK
- Action / إدخال سعر يدوي: ON_CLICK>NODE:NAVIGATE → 10.05 | النظام والترخيص / سعر الصرف اليدوي

## 90.27 | واجهات بحاجة للتصنيف / تحميل القائمة (`56:26599`)
- Back: ON_CLICK>BACK

## 90.28 | واجهات بحاجة للتصنيف / تم الحفظ بنجاح (`56:26665`)
- Action / تم: ON_CLICK>BACK

## 90.31 | واجهات بحاجة للتصنيف / إضافة منتج (`56:27623`)
- Back: ON_CLICK>BACK

## 90.33 | واجهات بحاجة للتصنيف / تأكيد إلغاء العملية (`56:27031`)
- مرتجع جديد: ON_CLICK>NODE:NAVIGATE → 03.05 | المبيعات والفواتير / اختيار الفاتورة
- Invoice #1042: ON_CLICK>NODE:NAVIGATE → 03.12 | المبيعات والفواتير / تفاصيل فاتورة بيع

## 90.35 | واجهات بحاجة للتصنيف / السماح باستخدام الكاميرا (`56:27657`)
- Back: ON_CLICK>BACK
- Action / السماح باستخدام الكاميرا: ON_CLICK>NODE:NAVIGATE → 02.01 | مسح الباركود / Compact
- Action / إدخال الباركود يدوياً: ON_CLICK>NODE:NAVIGATE → 02.04 | مسح الباركود / إدخال الباركود

## 90.36 | واجهات بحاجة للتصنيف / الكاميرا غير متاحة (`56:27682`)
- Back: ON_CLICK>BACK
- Action / إعادة طلب الإذن: ON_CLICK>NODE:NAVIGATE → 90.35 | واجهات بحاجة للتصنيف / السماح باستخدام الكاميرا
- Action / إدخال الباركود يدوياً: ON_CLICK>NODE:NAVIGATE → 02.04 | مسح الباركود / إدخال الباركود

## 90.37 | واجهات بحاجة للتصنيف / فعّل الكاميرا من الإعدادات (`56:27707`)
- Back: ON_CLICK>BACK
- Action / الإدخال اليدوي: ON_CLICK>NODE:NAVIGATE → 02.04 | مسح الباركود / إدخال الباركود

## 90.38 | واجهات بحاجة للتصنيف / انتهت الفترة التجريبية (`56:27732`)
- Action / تفعيل دكاني: ON_CLICK>NODE:NAVIGATE → 10.11 | النظام والترخيص / طلب تفعيل دكاني
- Action / متابعة القراءة: ON_CLICK>NODE:NAVIGATE → 01.01 | الرئيسية / V2

## 90.39 | واجهات بحاجة للتصنيف / الترخيص والتفعيل (`56:27874`)
- Back: ON_CLICK>BACK
- Action / تفعيل التطبيق: ON_CLICK>NODE:NAVIGATE → 10.11 | النظام والترخيص / طلب تفعيل دكاني
- Action / متابعة التجربة: ON_CLICK>NODE:NAVIGATE → 01.01 | الرئيسية / V2

## 90.40 | واجهات بحاجة للتصنيف / منتجات مضافة (`44:5861`)
- Back: ON_CLICK>BACK
- Invoice options: ON_CLICK>NODE:OVERLAY → 90.68 | واجهات بحاجة للتصنيف / خيارات الفاتورة
- Switch to barcode scanner: ON_CLICK>NODE:NAVIGATE → 02.01 | مسح الباركود / Compact
- Show added products only: ON_CLICK>NODE:NAVIGATE → 90.42 | واجهات بحاجة للتصنيف / مراجعة الفاتورة
- Product / حليب كامل الدسم: ON_CLICK>NODE:OVERLAY → 90.67 | واجهات بحاجة للتصنيف / تعديل بند
- Continue to shared checkout: ON_CLICK>NODE:NAVIGATE → 90.42 | واجهات بحاجة للتصنيف / مراجعة الفاتورة

## 90.41 | واجهات بحاجة للتصنيف / جديدة (`44:5748`)
- Back: ON_CLICK>BACK
- Invoice options: ON_CLICK>NODE:OVERLAY → 90.68 | واجهات بحاجة للتصنيف / خيارات الفاتورة
- Switch to barcode scanner: ON_CLICK>NODE:NAVIGATE → 02.01 | مسح الباركود / Compact
- Add product: ON_CLICK>NODE:NAVIGATE → 90.40 | واجهات بحاجة للتصنيف / منتجات مضافة

## 90.42 | واجهات بحاجة للتصنيف / مراجعة الفاتورة (`54:18351`)
- Button / back: ON_CLICK>BACK
- Row / حليب كامل الدسم: ON_CLICK>NODE:OVERLAY → 90.67 | واجهات بحاجة للتصنيف / تعديل بند
- Action / إضافة منتجات أخرى: ON_CLICK>NODE:NAVIGATE → 90.40 | واجهات بحاجة للتصنيف / منتجات مضافة
- Action / إضافة خصم: ON_CLICK>NODE:NAVIGATE → 90.43 | واجهات بحاجة للتصنيف / خصم الفاتورة
- Action / متابعة للدفع: ON_CLICK>NODE:NAVIGATE → 90.44 | واجهات بحاجة للتصنيف / إتمام البيع

## 90.43 | واجهات بحاجة للتصنيف / خصم الفاتورة (`54:18560`)
- Button / back: ON_CLICK>BACK
- Action / تطبيق الخصم: ON_CLICK>NODE:NAVIGATE → 90.42 | واجهات بحاجة للتصنيف / مراجعة الفاتورة

## 90.44 | واجهات بحاجة للتصنيف / إتمام البيع (`54:18595`)
- Button / back: ON_CLICK>BACK
- Action / جزئي: ON_CLICK>NODE:NAVIGATE → 90.49 | واجهات بحاجة للتصنيف / بيع جزئي
- Action / دين: ON_CLICK>NODE:NAVIGATE → 90.48 | واجهات بحاجة للتصنيف / بيع بالدين
- Action / شام كاش: ON_CLICK>NODE:NAVIGATE → 90.46 | واجهات بحاجة للتصنيف / الدفع عبر شام كاش
- Action / إكرامية اختيارية: ON_CLICK>NODE:NAVIGATE → 90.51 | واجهات بحاجة للتصنيف / إكرامية اختيارية
- Action / إضافة وسيلة قبض ثانية: ON_CLICK>NODE:NAVIGATE → 90.47 | واجهات بحاجة للتصنيف / الدفع بوسيلتين
- Action / اعتماد الفاتورة: ON_CLICK>NODE:NAVIGATE → 90.60 | واجهات بحاجة للتصنيف / تم البيع بنجاح

## 90.45 | واجهات بحاجة للتصنيف / الدفع بالدولار (`54:18647`)
- Button / back: ON_CLICK>BACK
- Action / اعتماد الفاتورة: ON_CLICK>NODE:NAVIGATE → 90.65 | واجهات بحاجة للتصنيف / نجاح البيع بالدولار

## 90.46 | واجهات بحاجة للتصنيف / الدفع عبر شام كاش (`54:18698`)
- Button / back: ON_CLICK>BACK
- Action / نقداً: ON_CLICK>NODE:NAVIGATE → 90.44 | واجهات بحاجة للتصنيف / إتمام البيع
- Action / اعتماد الفاتورة: ON_CLICK>NODE:NAVIGATE → 90.60 | واجهات بحاجة للتصنيف / تم البيع بنجاح

## 90.47 | واجهات بحاجة للتصنيف / الدفع بوسيلتين (`54:18744`)
- Button / back: ON_CLICK>BACK
- Action / اعتماد الفاتورة: ON_CLICK>NODE:NAVIGATE → 90.60 | واجهات بحاجة للتصنيف / تم البيع بنجاح

## 90.48 | واجهات بحاجة للتصنيف / بيع بالدين (`54:18801`)
- Button / back: ON_CLICK>BACK
- Action / مدفوع: ON_CLICK>NODE:NAVIGATE → 90.44 | واجهات بحاجة للتصنيف / إتمام البيع
- Action / جزئي: ON_CLICK>NODE:NAVIGATE → 90.49 | واجهات بحاجة للتصنيف / بيع جزئي
- Action / تغيير المدين: ON_CLICK>NODE:NAVIGATE → 90.50 | واجهات بحاجة للتصنيف / اختيار مدين
- Action / اعتماد الفاتورة: ON_CLICK>NODE:NAVIGATE → 90.63 | واجهات بحاجة للتصنيف / نجاح البيع بالدين

## 90.49 | واجهات بحاجة للتصنيف / بيع جزئي (`54:18846`)
- Button / back: ON_CLICK>BACK
- Action / مدفوع: ON_CLICK>NODE:NAVIGATE → 90.44 | واجهات بحاجة للتصنيف / إتمام البيع
- Action / دين: ON_CLICK>NODE:NAVIGATE → 90.48 | واجهات بحاجة للتصنيف / بيع بالدين
- Row / أبو سامر الحلبي: ON_CLICK>NODE:NAVIGATE → 90.50 | واجهات بحاجة للتصنيف / اختيار مدين
- Action / اعتماد الفاتورة: ON_CLICK>NODE:NAVIGATE → 90.64 | واجهات بحاجة للتصنيف / نجاح البيع الجزئي

## 90.50 | واجهات بحاجة للتصنيف / اختيار مدين (`54:18903`)
- Button / back: ON_CLICK>BACK
- Action / إضافة مدين جديد: ON_CLICK>NODE:NAVIGATE → 90.58 | واجهات بحاجة للتصنيف / إضافة مدين
- Row / أبو سامر الحلبي: ON_CLICK>BACK

## 90.51 | واجهات بحاجة للتصنيف / إكرامية اختيارية (`54:18972`)
- Button / back: ON_CLICK>BACK
- Action / تأكيد: ON_CLICK>NODE:NAVIGATE → 90.44 | واجهات بحاجة للتصنيف / إتمام البيع

## 90.52 | واجهات بحاجة للتصنيف / الباقي غير متوفر (`54:19009`)
- Button / back: ON_CLICK>BACK
- Action / تعديل الدفع: ON_CLICK>NODE:NAVIGATE → 90.44 | واجهات بحاجة للتصنيف / إتمام البيع

## 90.53 | واجهات بحاجة للتصنيف / إلغاء المسودة (`54:19176`)
- Button / close: ON_CLICK>BACK
- Action / العودة إلى الفاتورة: ON_CLICK>NODE:NAVIGATE → 90.40 | واجهات بحاجة للتصنيف / منتجات مضافة
- Action / تأكيد الإلغاء: ON_CLICK>NODE:NAVIGATE → 01.01 | الرئيسية / V2

## 90.54 | واجهات بحاجة للتصنيف / تحديث أسعار المسودة (`54:19317`)
- Button / back: ON_CLICK>BACK
- Action / اعتماد الأسعار المحدثة: ON_CLICK>NODE:NAVIGATE → 90.42 | واجهات بحاجة للتصنيف / مراجعة الفاتورة

## 90.55 | واجهات بحاجة للتصنيف / المخزون غير كافٍ (`54:19352`)
- Button / close: ON_CLICK>BACK
- Action / تأكيد ومتابعة البيع: ON_CLICK>NODE:NAVIGATE → 90.44 | واجهات بحاجة للتصنيف / إتمام البيع

## 90.56 | واجهات بحاجة للتصنيف / لا يمكن إكمال البيع (`54:19502`)
- Button / back: ON_CLICK>BACK
- Action / تعديل الكميات: ON_CLICK>NODE:NAVIGATE → 90.42 | واجهات بحاجة للتصنيف / مراجعة الفاتورة

## 90.57 | واجهات بحاجة للتصنيف / تنبيه صلاحية المنتج (`54:19528`)
- Button / close: ON_CLICK>BACK
- Action / متابعة بعد المراجعة: ON_CLICK>NODE:NAVIGATE → 90.44 | واجهات بحاجة للتصنيف / إتمام البيع

## 90.58 | واجهات بحاجة للتصنيف / إضافة مدين (`54:18938`)
- Button / back: ON_CLICK>BACK
- Action / حفظ واختيار المدين: ON_CLICK>NODE:NAVIGATE → 90.48 | واجهات بحاجة للتصنيف / بيع بالدين

## 90.59 | واجهات بحاجة للتصنيف / تعديل بند (`54:18393`)
- Button / close: ON_CLICK>BACK
- Action / حفظ التعديل: ON_CLICK>NODE:NAVIGATE → 90.42 | واجهات بحاجة للتصنيف / مراجعة الفاتورة

## 90.60 | واجهات بحاجة للتصنيف / تم البيع بنجاح (`54:19806`)
- Button / back: ON_CLICK>BACK
- Action / العودة إلى الرئيسية: ON_CLICK>NODE:NAVIGATE → 01.01 | الرئيسية / V2
- Action / بيع جديد: ON_CLICK>NODE:NAVIGATE → 90.41 | واجهات بحاجة للتصنيف / جديدة

## 90.61 | واجهات بحاجة للتصنيف / خيارات الفاتورة (`54:19035`)
- Button / close: ON_CLICK>BACK
- Action / تعليق الفاتورة: ON_CLICK>NODE:NAVIGATE → 03.04 | المبيعات والفواتير / الفواتير المعلقة
- Action / متابعة البيع: ON_CLICK>BACK
- Action / إلغاء المسودة: ON_CLICK>NODE:OVERLAY → 90.69 | واجهات بحاجة للتصنيف / إلغاء المسودة

## 90.88 | واجهات بحاجة للتصنيف / نواقص المحل (`45:6409`)
- Back to products: ON_CLICK>BACK

## 90.89 | واجهات بحاجة للتصنيف / منتجات نافدة (`45:6606`)
- Back to products: ON_CLICK>BACK

## 90.90 | واجهات بحاجة للتصنيف / وحدة القياس (`54:20598`)
- Button / back: ON_CLICK>BACK
- Action / اعتماد الوحدة: ON_CLICK>BACK

## 90.91 | واجهات بحاجة للتصنيف / وحدات التعبئة (`54:20651`)
- Button / back: ON_CLICK>BACK
- Row / باكيت: ON_CLICK>NODE:NAVIGATE → 90.93 | واجهات بحاجة للتصنيف / تعديل وحدة التعبئة
- Action / إضافة وحدة: ON_CLICK>NODE:NAVIGATE → 90.92 | واجهات بحاجة للتصنيف / إضافة وحدة تعبئة

## 90.92 | واجهات بحاجة للتصنيف / إضافة وحدة تعبئة (`54:20688`)
- Button / back: ON_CLICK>BACK
- Action / حفظ الوحدة: ON_CLICK>NODE:NAVIGATE → 90.91 | واجهات بحاجة للتصنيف / وحدات التعبئة

## 90.93 | واجهات بحاجة للتصنيف / تعديل وحدة التعبئة (`54:20727`)
- Button / back: ON_CLICK>BACK
- Action / حفظ التعديل: ON_CLICK>NODE:NAVIGATE → 90.91 | واجهات بحاجة للتصنيف / وحدات التعبئة

## 90.94 | واجهات بحاجة للتصنيف / دفعات المنتج (`54:20763`)
- Button / back: ON_CLICK>BACK
- Row / دفعة B-014: ON_CLICK>NODE:NAVIGATE → 90.97 | واجهات بحاجة للتصنيف / تفاصيل الدفعة
- Action / إضافة دفعة: ON_CLICK>NODE:NAVIGATE → 90.96 | واجهات بحاجة للتصنيف / إضافة دفعة

## 90.95 | واجهات بحاجة للتصنيف / صلاحية المنتجات (`54:20869`)
- Button / back: ON_CLICK>BACK
- Row / حليب كامل الدسم: ON_CLICK>NODE:NAVIGATE → 90.94 | واجهات بحاجة للتصنيف / دفعات المنتج

## 90.96 | واجهات بحاجة للتصنيف / إضافة دفعة (`54:20800`)
- Button / back: ON_CLICK>BACK
- Action / متابعة تسجيل الشراء: ON_CLICK>NODE:NAVIGATE → 05.16 | المشتريات / الدفع

## 90.97 | واجهات بحاجة للتصنيف / تفاصيل الدفعة (`54:20834`)
- Button / back: ON_CLICK>BACK
- Action / عرض الحركات المرتبطة: ON_CLICK>NODE:NAVIGATE → 04.18 | المنتجات / سجل حركات المخزون
- Action / تسجيل تالف: ON_CLICK>NODE:NAVIGATE → 04.22 | المنتجات / تسجيل تالف

## 90.98 | واجهات بحاجة للتصنيف / استيراد المنتجات (`54:21184`)
- Button / back: ON_CLICK>BACK
- Action / اختيار ملف من الجهاز: ON_CLICK>NODE:NAVIGATE → 90.99 | واجهات بحاجة للتصنيف / اختيار ورقة البيانات
- Action / اختيار ملف Excel: ON_CLICK>NODE:NAVIGATE → 90.99 | واجهات بحاجة للتصنيف / اختيار ورقة البيانات

## 90.99 | واجهات بحاجة للتصنيف / اختيار ورقة البيانات (`54:21214`)
- Button / back: ON_CLICK>BACK
- Action / ربط الأعمدة: ON_CLICK>NODE:NAVIGATE → 90.100 | واجهات بحاجة للتصنيف / ربط أعمدة Excel

## 90.100 | واجهات بحاجة للتصنيف / ربط أعمدة Excel (`54:21249`)
- Button / back: ON_CLICK>BACK
- Action / معاينة البيانات: ON_CLICK>NODE:NAVIGATE → 90.101 | واجهات بحاجة للتصنيف / معاينة الاستيراد

## 90.101 | واجهات بحاجة للتصنيف / معاينة الاستيراد (`54:21321`)
- Button / back: ON_CLICK>BACK
- Action / عرض الصفوف المرفوضة: ON_CLICK>NODE:NAVIGATE → 90.104 | واجهات بحاجة للتصنيف / أخطاء الاستيراد
- Action / مراجعة التكرارات: ON_CLICK>NODE:NAVIGATE → 90.102 | واجهات بحاجة للتصنيف / معالجة التكرارات

## 90.102 | واجهات بحاجة للتصنيف / معالجة التكرارات (`54:21363`)
- Button / back: ON_CLICK>BACK
- Action / متابعة المراجعة: ON_CLICK>NODE:NAVIGATE → 90.103 | واجهات بحاجة للتصنيف / مراجعة أرصدة الاستيراد

## 90.103 | واجهات بحاجة للتصنيف / مراجعة أرصدة الاستيراد (`54:21406`)
- Button / back: ON_CLICK>BACK
- Action / اعتماد الاختيار: ON_CLICK>NODE:NAVIGATE → 90.105 | واجهات بحاجة للتصنيف / اعتماد الاستيراد

## 90.104 | واجهات بحاجة للتصنيف / أخطاء الاستيراد (`54:21440`)
- Button / back: ON_CLICK>BACK

## 90.105 | واجهات بحاجة للتصنيف / اعتماد الاستيراد (`54:21488`)
- Button / back: ON_CLICK>BACK
- Action / استيراد المنتجات: ON_CLICK>NODE:NAVIGATE → 90.106 | واجهات بحاجة للتصنيف / نتيجة الاستيراد

## 90.106 | واجهات بحاجة للتصنيف / نتيجة الاستيراد (`54:21519`)
- Button / back: ON_CLICK>BACK
- Action / عرض الأخطاء: ON_CLICK>NODE:NAVIGATE → 90.104 | واجهات بحاجة للتصنيف / أخطاء الاستيراد
- Action / عرض المنتجات: ON_CLICK>NODE:NAVIGATE → 04.07 | المنتجات / المنتجـات

## 90.107 | واجهات بحاجة للتصنيف / تصفية الحركات (`54:22673`)
- Button / back: ON_CLICK>BACK
- Action / عرض النتائج: ON_CLICK>NODE:NAVIGATE → 90.111 | واجهات بحاجة للتصنيف / تفاصيل المدين

## 90.108 | واجهات بحاجة للتصنيف / أرشفة المدين (`54:22911`)
- Button / back: ON_CLICK>BACK
- Action / تأكيد الأرشفة: ON_CLICK>NODE:NAVIGATE → 90.109 | واجهات بحاجة للتصنيف / المدينون المؤرشفون

## 90.109 | واجهات بحاجة للتصنيف / المدينون المؤرشفون (`54:22936`)
- Button / back: ON_CLICK>BACK
- Action / استعادة المدين: ON_CLICK>NODE:NAVIGATE → 07.01 | الديون / الديون

## 90.110 | واجهات بحاجة للتصنيف / إضافة مدين (`29:2273`)
- Back button: ON_CLICK>BACK
- Save button: ON_CLICK>NODE:NAVIGATE → 07.01 | الديون / الديون

## 90.111 | واجهات بحاجة للتصنيف / تفاصيل المدين (`29:1969`)
- Back to debtors: ON_CLICK>BACK
- Debtor options: ON_CLICK>NODE:OVERLAY → 90.84 | واجهات بحاجة للتصنيف / خيارات المدين
- Register payment: ON_CLICK>NODE:OVERLAY → 90.85 | واجهات بحاجة للتصنيف / تسجيل تسديد
- Register debt: ON_CLICK>NODE:OVERLAY → 90.86 | واجهات بحاجة للتصنيف / تسجيل دين
- Account statement: ON_CLICK>NODE:NAVIGATE → 90.114 | واجهات بحاجة للتصنيف / كشف الحساب
- Debt waiver: ON_CLICK>NODE:OVERLAY → 90.87 | واجهات بحاجة للتصنيف / إعفاء من الدين
- Transaction type filter: ON_CLICK>NODE:NAVIGATE → 90.107 | واجهات بحاجة للتصنيف / تصفية الحركات
- Transaction / تسديد نقدي: ON_CLICK>NODE:NAVIGATE → 07.09 | الديون / تفاصيل حركة الدين

## 90.112 | واجهات بحاجة للتصنيف / تعديل المدين (`29:2470`)
- Back button: ON_CLICK>BACK
- Save button: ON_CLICK>NODE:NAVIGATE → 90.111 | واجهات بحاجة للتصنيف / تفاصيل المدين

## 90.113 | واجهات بحاجة للتصنيف / خيارات المدين (`54:22517`)
- Button / close: ON_CLICK>BACK
- Action / تعديل بيانات المدين: ON_CLICK>NODE:NAVIGATE → 90.112 | واجهات بحاجة للتصنيف / تعديل المدين
- Action / كشف الحساب: ON_CLICK>NODE:NAVIGATE → 90.114 | واجهات بحاجة للتصنيف / كشف الحساب
- Action / أرشفة المدين: ON_CLICK>NODE:NAVIGATE → 90.108 | واجهات بحاجة للتصنيف / أرشفة المدين

## 90.114 | واجهات بحاجة للتصنيف / كشف الحساب (`29:2705`)
- Back button: ON_CLICK>BACK

## 90.115 | واجهات بحاجة للتصنيف / فترة كشف الحساب (`54:22966`)
- Button / back: ON_CLICK>BACK
- Action / عرض الكشف: ON_CLICK>NODE:NAVIGATE → 90.114 | واجهات بحاجة للتصنيف / كشف الحساب

## 90.116 | واجهات بحاجة للتصنيف / معاينة كشف الحساب (`54:22994`)
- Button / back: ON_CLICK>BACK

## 90.117 | واجهات بحاجة للتصنيف / Dark (`59:29229`)
- Primary action / Scan barcode: ON_CLICK>NODE:NAVIGATE → 02.01 | مسح الباركود / Compact
- USD exchange rate: ON_CLICK>NODE:NAVIGATE → 09.01 | الإعدادات والمزيد / تلقائي
- Manual invoice action: ON_CLICK>NODE:NAVIGATE → 90.41 | واجهات بحاجة للتصنيف / جديدة
- View all invoices: ON_CLICK>NODE:NAVIGATE → 90.119 | واجهات بحاجة للتصنيف / Dark
- المزيد: ON_CLICK>NODE:NAVIGATE → 90.121 | واجهات بحاجة للتصنيف / Dark
- الديون: ON_CLICK>NODE:NAVIGATE → 90.120 | واجهات بحاجة للتصنيف / Dark
- الفواتير: ON_CLICK>NODE:NAVIGATE → 90.119 | واجهات بحاجة للتصنيف / Dark
- المنتجات: ON_CLICK>NODE:NAVIGATE → 90.118 | واجهات بحاجة للتصنيف / Dark

## 90.118 | واجهات بحاجة للتصنيف / Dark (`59:29383`)
- إضافة منتج: ON_CLICK>NODE:NAVIGATE → 04.14 | المنتجات / إضافة منتج
- مسح الباركود: ON_CLICK>NODE:NAVIGATE → 02.05 | مسح الباركود / البحث بالباركود
- منتجات نافدة: ON_CLICK>NODE:NAVIGATE → 90.89 | واجهات بحاجة للتصنيف / منتجات نافدة
- نواقص المحل: ON_CLICK>NODE:NAVIGATE → 90.88 | واجهات بحاجة للتصنيف / نواقص المحل
- المزيد: ON_CLICK>NODE:NAVIGATE → 90.121 | واجهات بحاجة للتصنيف / Dark
- الديون: ON_CLICK>NODE:NAVIGATE → 90.120 | واجهات بحاجة للتصنيف / Dark
- الفواتير: ON_CLICK>NODE:NAVIGATE → 90.119 | واجهات بحاجة للتصنيف / Dark
- الرئيسية: ON_CLICK>NODE:NAVIGATE → 90.117 | واجهات بحاجة للتصنيف / Dark

## 90.119 | واجهات بحاجة للتصنيف / Dark (`59:29679`)
- مرتجع جديد: ON_CLICK>NODE:NAVIGATE → 03.05 | المبيعات والفواتير / اختيار الفاتورة
- المرتجعات: ON_CLICK>NODE:NAVIGATE → 06.01 | المرتجعات / المرتجعات
- المشتريات: ON_CLICK>NODE:NAVIGATE → 05.01 | المشتريات / المشتريـات
- Invoice #1042: ON_CLICK>NODE:NAVIGATE → 03.12 | المبيعات والفواتير / تفاصيل فاتورة بيع
- المزيد: ON_CLICK>NODE:NAVIGATE → 90.121 | واجهات بحاجة للتصنيف / Dark
- الديون: ON_CLICK>NODE:NAVIGATE → 90.120 | واجهات بحاجة للتصنيف / Dark
- المنتجات: ON_CLICK>NODE:NAVIGATE → 90.118 | واجهات بحاجة للتصنيف / Dark
- الرئيسية: ON_CLICK>NODE:NAVIGATE → 90.117 | واجهات بحاجة للتصنيف / Dark

## 90.120 | واجهات بحاجة للتصنيف / Dark (`59:29874`)
- إضافة مدين: ON_CLICK>NODE:NAVIGATE → 90.110 | واجهات بحاجة للتصنيف / إضافة مدين
- Debtor / أبو سامر الحلبي: ON_CLICK>NODE:NAVIGATE → 90.111 | واجهات بحاجة للتصنيف / تفاصيل المدين
- المزيد: ON_CLICK>NODE:NAVIGATE → 90.121 | واجهات بحاجة للتصنيف / Dark
- الفواتير: ON_CLICK>NODE:NAVIGATE → 90.119 | واجهات بحاجة للتصنيف / Dark
- المنتجات: ON_CLICK>NODE:NAVIGATE → 90.118 | واجهات بحاجة للتصنيف / Dark
- الرئيسية: ON_CLICK>NODE:NAVIGATE → 90.117 | واجهات بحاجة للتصنيف / Dark

## 90.121 | واجهات بحاجة للتصنيف / Dark (`59:30051`)
- Shop profile card: ON_CLICK>NODE:NAVIGATE → 09.04 | الإعدادات والمزيد / بيانات المحل
- Cash and balances: ON_CLICK>NODE:NAVIGATE → 09.07 | الإعدادات والمزيد / الصندوق والأرصدة
- Expenses: ON_CLICK>NODE:NAVIGATE → 09.17 | الإعدادات والمزيد / المصروفات
- Inventory audit: ON_CLICK>NODE:NAVIGATE → 09.29 | الإعدادات والمزيد / الجرد
- Reports and statistics: ON_CLICK>NODE:NAVIGATE → 08.01 | التقارير / التقارير والإحصائيات
- Backup and restore: ON_CLICK>NODE:NAVIGATE → 09.48 | الإعدادات والمزيد / النسخ الاحتياطي
- Settings: ON_CLICK>NODE:NAVIGATE → 10.01 | النظام والترخيص / الإعدادات
- الديون: ON_CLICK>NODE:NAVIGATE → 90.120 | واجهات بحاجة للتصنيف / Dark
- الفواتير: ON_CLICK>NODE:NAVIGATE → 90.119 | واجهات بحاجة للتصنيف / Dark
- المنتجات: ON_CLICK>NODE:NAVIGATE → 90.118 | واجهات بحاجة للتصنيف / Dark
- الرئيسية: ON_CLICK>NODE:NAVIGATE → 90.117 | واجهات بحاجة للتصنيف / Dark

## 90.122 | واجهات بحاجة للتصنيف / Dark (`59:30200`)
- Button / back: ON_CLICK>BACK
- Action / جزئي: ON_CLICK>NODE:NAVIGATE → 90.49 | واجهات بحاجة للتصنيف / بيع جزئي
- Action / دين: ON_CLICK>NODE:NAVIGATE → 90.48 | واجهات بحاجة للتصنيف / بيع بالدين
- Action / شام كاش: ON_CLICK>NODE:NAVIGATE → 90.46 | واجهات بحاجة للتصنيف / الدفع عبر شام كاش
- Action / اعتماد الفاتورة: ON_CLICK>NODE:NAVIGATE → 90.60 | واجهات بحاجة للتصنيف / تم البيع بنجاح

## 90.62 | واجهات بحاجة للتصنيف / التفعيل المباشر أثناء الإعداد (`64:30714`)
- Button / back: ON_CLICK>BACK
- Primary action: ON_CLICK>NODE:NAVIGATE → 90.66 | واجهات بحاجة للتصنيف / نجاح التفعيل أثناء الإعداد

## 90.63 | واجهات بحاجة للتصنيف / نجاح البيع بالدين (`64:30528`)
- Button / back: ON_CLICK>BACK
- Action / العودة إلى الرئيسية: ON_CLICK>NODE:NAVIGATE → 01.01 | الرئيسية / V2
- Action / بيع جديد: ON_CLICK>NODE:NAVIGATE → 90.41 | واجهات بحاجة للتصنيف / جديدة

## 90.64 | واجهات بحاجة للتصنيف / نجاح البيع الجزئي (`64:30590`)
- Button / back: ON_CLICK>BACK
- Action / العودة إلى الرئيسية: ON_CLICK>NODE:NAVIGATE → 01.01 | الرئيسية / V2
- Action / بيع جديد: ON_CLICK>NODE:NAVIGATE → 90.41 | واجهات بحاجة للتصنيف / جديدة

## 90.65 | واجهات بحاجة للتصنيف / نجاح البيع بالدولار (`64:30652`)
- Button / back: ON_CLICK>BACK
- Action / العودة إلى الرئيسية: ON_CLICK>NODE:NAVIGATE → 01.01 | الرئيسية / V2
- Action / بيع جديد: ON_CLICK>NODE:NAVIGATE → 90.41 | واجهات بحاجة للتصنيف / جديدة

## 90.66 | واجهات بحاجة للتصنيف / نجاح التفعيل أثناء الإعداد (`64:30753`)
- Button / back: ON_CLICK>BACK
- Action / متابعة الاستخدام: ON_CLICK>NODE:NAVIGATE → 90.03 | واجهات بحاجة للتصنيف / بيانات محلك

## 90.67 | واجهات بحاجة للتصنيف / تعديل بند (`64:30839`)
- Modal backdrop: ON_CLICK>CLOSE
- Button / close: ON_CLICK>CLOSE
- Action / حفظ التعديل: ON_CLICK>NODE:NAVIGATE → 90.42 | واجهات بحاجة للتصنيف / مراجعة الفاتورة

## 90.68 | واجهات بحاجة للتصنيف / خيارات الفاتورة (`64:31006`)
- Modal backdrop: ON_CLICK>CLOSE
- Button / close: ON_CLICK>CLOSE
- Action / تعليق الفاتورة: ON_CLICK>NODE:NAVIGATE → 03.04 | المبيعات والفواتير / الفواتير المعلقة
- Action / متابعة البيع: ON_CLICK>CLOSE
- Action / إلغاء المسودة: ON_CLICK>NODE:OVERLAY → 90.69 | واجهات بحاجة للتصنيف / إلغاء المسودة

## 90.69 | واجهات بحاجة للتصنيف / إلغاء المسودة (`64:31147`)
- Modal backdrop: ON_CLICK>CLOSE
- Button / close: ON_CLICK>CLOSE
- Action / العودة إلى الفاتورة: ON_CLICK>NODE:NAVIGATE → 90.40 | واجهات بحاجة للتصنيف / منتجات مضافة
- Action / تأكيد الإلغاء: ON_CLICK>NODE:NAVIGATE → 01.01 | الرئيسية / V2

## 90.70 | واجهات بحاجة للتصنيف / خيارات المنتج (`64:31288`)
- Modal backdrop: ON_CLICK>CLOSE
- Button / close: ON_CLICK>CLOSE
- Action / تعديل بيانات المنتج: ON_CLICK>NODE:NAVIGATE → 04.15 | المنتجات / تعديل المنتج
- Action / تعديل سعر البيع: ON_CLICK>NODE:NAVIGATE → 04.26 | المنتجات / تعديل سعر المنتج
- Action / تسجيل تالف: ON_CLICK>NODE:NAVIGATE → 04.22 | المنتجات / تسجيل تالف
- Action / تسوية المخزون: ON_CLICK>NODE:NAVIGATE → 04.20 | المنتجات / تسوية المخزون
- Action / أرشفة أو حذف المنتج: ON_CLICK>NODE:NAVIGATE → 04.29 | المنتجات / تعذر أرشفة المنتج

## 90.71 | واجهات بحاجة للتصنيف / فلتر التاريخ (`64:31387`)
- Modal backdrop: ON_CLICK>CLOSE
- Apply filter: ON_CLICK>NODE:NAVIGATE → 03.01 | المبيعات والفواتير / المبيعات

## 90.72 | واجهات بحاجة للتصنيف / فلتر حالة الدفع (`64:31595`)
- Modal backdrop: ON_CLICK>CLOSE
- Apply filter: ON_CLICK>NODE:NAVIGATE → 03.01 | المبيعات والفواتير / المبيعات

## 90.73 | واجهات بحاجة للتصنيف / خيارات الفاتورة (`64:31789`)
- Backdrop: ON_CLICK>CLOSE
- Close: ON_CLICK>CLOSE
- Option / تعديل الفاتورة: ON_CLICK>NODE:NAVIGATE → 03.13 | المبيعات والفواتير / تعديل فاتورة البيع
- Option / مشاركة PDF: ON_CLICK>NODE:NAVIGATE → 03.11 | المبيعات والفواتير / معاينة الفاتورة PDF
- Option / إلغاء الفاتورة: ON_CLICK>NODE:OVERLAY → 90.74 | واجهات بحاجة للتصنيف / إلغاء فاتورة البيع

## 90.74 | واجهات بحاجة للتصنيف / إلغاء فاتورة البيع (`64:31860`)
- Modal backdrop: ON_CLICK>CLOSE
- Button / close: ON_CLICK>CLOSE
- Action / تأكيد الإلغاء: ON_CLICK>NODE:NAVIGATE → 03.14 | المبيعات والفواتير / تعذر تعديل الفاتورة

## 90.75 | واجهات بحاجة للتصنيف / فلتر التاريخ (`64:31937`)
- Modal backdrop: ON_CLICK>CLOSE
- Apply filter: ON_CLICK>NODE:NAVIGATE → 05.01 | المشتريات / المشتريـات

## 90.76 | واجهات بحاجة للتصنيف / فلتر حالة الدفع (`64:32145`)
- Modal backdrop: ON_CLICK>CLOSE
- Apply filter: ON_CLICK>NODE:NAVIGATE → 05.01 | المشتريات / المشتريـات

## 90.77 | واجهات بحاجة للتصنيف / خيارات الفاتورة (`64:32339`)
- Backdrop: ON_CLICK>CLOSE
- Close: ON_CLICK>CLOSE
- Option / تسديد المستحق: ON_CLICK>NODE:NAVIGATE → 05.05 | المشتريات / تسديد مستحق فاتورة
- Option / عرض سجل التسديدات: ON_CLICK>NODE:NAVIGATE → 05.09 | المشتريات / سجل تسديدات الشراء
- Option / مرتجع شراء: ON_CLICK>NODE:NAVIGATE → 06.10 | المرتجعات / اختيار الفاتورة

## 90.78 | واجهات بحاجة للتصنيف / إضافة بند (`64:32407`)
- Backdrop: ON_CLICK>CLOSE
- Close: ON_CLICK>CLOSE
- Save line: ON_CLICK>NODE:NAVIGATE → 05.15 | المشتريات / المنتجات

## 90.79 | واجهات بحاجة للتصنيف / تعديل بند (`64:32497`)
- Backdrop: ON_CLICK>CLOSE
- Close: ON_CLICK>CLOSE
- Save line: ON_CLICK>NODE:NAVIGATE → 05.15 | المشتريات / المنتجات

## 90.80 | واجهات بحاجة للتصنيف / فلتر التاريخ (`64:32583`)
- Modal backdrop: ON_CLICK>CLOSE
- Apply filter: ON_CLICK>NODE:NAVIGATE → 06.01 | المرتجعات / المرتجعات

## 90.81 | واجهات بحاجة للتصنيف / فلتر نوع المرتجع (`64:32791`)
- Modal backdrop: ON_CLICK>CLOSE
- Apply filter: ON_CLICK>NODE:NAVIGATE → 06.01 | المرتجعات / المرتجعات

## 90.82 | واجهات بحاجة للتصنيف / خيارات الفاتورة (`64:32988`)
- Backdrop: ON_CLICK>CLOSE
- Close: ON_CLICK>CLOSE
- Option / تعديل المرتجع: ON_CLICK>NODE:NAVIGATE → 06.26 | المرتجعات / تعديل المرتجع
- Option / عرض الفاتورة الأصلية: ON_CLICK>NODE:NAVIGATE → 03.12 | المبيعات والفواتير / تفاصيل فاتورة بيع
- Option / إلغاء المرتجع: ON_CLICK>NODE:OVERLAY → 90.83 | واجهات بحاجة للتصنيف / إلغاء المرتجع

## 90.83 | واجهات بحاجة للتصنيف / إلغاء المرتجع (`64:33056`)
- Modal backdrop: ON_CLICK>CLOSE
- Button / close: ON_CLICK>CLOSE
- Action / تأكيد الإلغاء: ON_CLICK>NODE:NAVIGATE → 06.01 | المرتجعات / المرتجعات

## 90.84 | واجهات بحاجة للتصنيف / خيارات المدين (`64:33130`)
- Modal backdrop: ON_CLICK>CLOSE
- Button / close: ON_CLICK>CLOSE
- Action / تعديل بيانات المدين: ON_CLICK>NODE:NAVIGATE → 90.112 | واجهات بحاجة للتصنيف / تعديل المدين
- Action / كشف الحساب: ON_CLICK>NODE:NAVIGATE → 90.114 | واجهات بحاجة للتصنيف / كشف الحساب
- Action / أرشفة المدين: ON_CLICK>NODE:NAVIGATE → 90.108 | واجهات بحاجة للتصنيف / أرشفة المدين

## 90.85 | واجهات بحاجة للتصنيف / تسجيل تسديد (`64:33286`)
- Modal overlay: ON_CLICK>CLOSE
- Close sheet: ON_CLICK>CLOSE
- Confirm action: ON_CLICK>NODE:NAVIGATE → 90.111 | واجهات بحاجة للتصنيف / تفاصيل المدين

## 90.86 | واجهات بحاجة للتصنيف / تسجيل دين (`64:33484`)
- Modal overlay: ON_CLICK>CLOSE
- Close sheet: ON_CLICK>CLOSE
- Confirm action: ON_CLICK>NODE:NAVIGATE → 90.111 | واجهات بحاجة للتصنيف / تفاصيل المدين

## 90.87 | واجهات بحاجة للتصنيف / إعفاء من الدين (`64:33669`)
- Modal overlay: ON_CLICK>CLOSE
- Close sheet: ON_CLICK>CLOSE
- Confirm action: ON_CLICK>NODE:NAVIGATE → 90.111 | واجهات بحاجة للتصنيف / تفاصيل المدين

## ARCHIVE / 04.13 | المنتجات / إضافة منتج بالباركود (`46:6998`)
- Back: ON_CLICK>BACK
- Save product: ON_CLICK>NODE:NAVIGATE → 04.13 | المنتجات / تفاصيل المنتج
