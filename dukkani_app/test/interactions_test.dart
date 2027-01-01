import 'package:dukkani/app.dart';
import 'package:dukkani/core/widgets/kit.dart';
import 'package:dukkani/data/shop.dart';
import 'package:dukkani/features/notifications/data/unread_store.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'home_screen_test.dart' show loadFonts;

void main() {
  setUpAll(loadFonts);
  setUp(() {
    invoiceSection.value = 0;
  });

  String? top() => AppRouteStack.instance.top?.settings.name;

  Future<void> open(WidgetTester tester, String path) async {
    tester.view.physicalSize = const Size(390, 891);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(DukkaniApp(key: UniqueKey()));
    await tester.pumpAndSettle();
    if (path == '/') return;
    tester.state<NavigatorState>(find.byType(Navigator)).pushNamed(path);
    await tester.pumpAndSettle();
  }

  /// Puts one of each of these products in the sale being made.
  void sell(List<String> names) {
    for (final name in names) {
      shop.draft.value = shop.draft.value.scan(
        shop.products.value.firstWhere((p) => p.name == name),
      );
    }
  }

  /// Scrolls the lazy list on show until [label] can be tapped.
  Future<void> reach(WidgetTester tester, String label) async {
    await tester.scrollUntilVisible(
      find.text(label),
      200,
      scrollable: find
          .descendant(
            of: find.byType(ListView).last,
            matching: find.byType(Scrollable),
          )
          .first,
    );
    await tester.pumpAndSettle();
  }

  Future<void> tap(WidgetTester tester, Finder target) async {
    await tester.tap(target);
    await tester.pumpAndSettle();
  }

  testWidgets('exchange rate slides between its two sides', (tester) async {
    await open(tester, '/settings/exchange-rate');
    final auto = find.text('تحديث السعر الآن').hitTestable();
    final manual = find.text('يبقى السعر ثابتاً حتى تعدّله يدوياً.');
    expect(auto, findsOneWidget);
    expect(manual.hitTestable(), findsNothing);

    // By dragging the highlight, then the content, then with a tap.
    await tester.drag(find.text('تلقائي'), const Offset(-150, 0));
    await tester.pumpAndSettle();
    expect(manual.hitTestable(), findsOneWidget);
    expect(find.textContaining('· يدوي'), findsOneWidget);
    await tester.drag(manual, const Offset(-250, 0));
    await tester.pumpAndSettle();
    expect(auto, findsOneWidget);
    await tap(tester, find.text('يدوي'));
    expect(manual.hitTestable(), findsOneWidget);
    expect(top(), '/settings/exchange-rate');
  });

  testWidgets('caret is about as tall as the text', (tester) async {
    await open(tester, '/settings/exchange-rate-manual');
    final field = tester.widget<EditableText>(find.byType(EditableText).last);
    expect(field.cursorHeight, lessThan(24));
  });

  testWidgets('bottom bar opens the tab it is dropped on', (tester) async {
    await open(tester, '/');
    Finder item(AppTab tab) => find
        .byWidgetPredicate(
          (w) => w is Semantics && w.properties.label == tab.label,
        )
        .last;
    final from = tester.getCenter(item(AppTab.home));
    final to = tester.getCenter(item(AppTab.debts));
    final finger = await tester.startGesture(from);
    await finger.moveBy(const Offset(-30, 0));
    await finger.moveTo(to);
    await tester.pump(const Duration(milliseconds: 200));
    expect(top(), '/', reason: 'nothing opens before the drop');
    await finger.up();
    await tester.pumpAndSettle();
    expect(top(), '/debts');
    await tap(tester, item(AppTab.products));
    expect(top(), '/products');
  });

  testWidgets('home search narrows the latest invoices', (tester) async {
    await open(tester, '/');
    await tester.enterText(find.byType(TextField), 'خالد');
    await tester.pumpAndSettle();
    expect(find.text('خالد المنجد'), findsWidgets);
    expect(find.text('بيع مباشر'), findsNothing);
    await tester.enterText(find.byType(TextField), 'xyz');
    await tester.pumpAndSettle();
    expect(find.text('لا توجد فاتورة بهذا الاسم أو الرقم.'), findsOneWidget);
    expect(top(), '/');
  });

  testWidgets('manual invoice keeps search in place', (tester) async {
    await open(tester, '/sale/manual');
    final search = find.byType(TextField);
    final before = tester.getTopLeft(search);
    final first = tester.getTopLeft(find.text('زيت نباتي'));
    await tester.drag(find.text('زيت نباتي'), const Offset(0, -60));
    await tester.pumpAndSettle();
    expect(tester.getTopLeft(search), before);
    expect(tester.getTopLeft(find.text('زيت نباتي')).dy, lessThan(first.dy));

    await tap(tester, find.text('الألبان'));
    expect(find.text('حليب كامل الدسم'), findsOneWidget);
    expect(find.text('شاي أسود'), findsNothing);

    await tap(tester, find.byTooltip('مسح الباركود'));
    expect(top(), '/sale/find-barcode');
    await tap(tester, find.text('إدخال الباركود يدوياً'));
    await tester.enterText(find.byType(TextField), '6291041500213');
    await tester.pumpAndSettle();
    await tap(tester, find.text('بحث عن المنتج'));
    expect(top(), '/sale/manual');
    expect(find.text('حليب كامل الدسم'), findsOneWidget);
    expect(find.text('سكر أبيض 1 كغ'), findsNothing);
  });

  testWidgets('review adds products from their own page', (tester) async {
    sell(['حليب كامل الدسم', 'حليب كامل الدسم', 'شاي أسود']);
    await open(tester, '/sale/review');
    await tap(tester, find.text('إضافة منتجات أخرى'));
    expect(top(), '/sale/add-products');
    await tap(tester, find.byTooltip('إضافة أرز 1 كغ'));
    await tap(tester, find.text('إضافة إلى الفاتورة (1)'));
    expect(top(), '/sale/review');
    expect(find.text('أرز 1 كغ'), findsOneWidget);
    expect(find.text('173 ل.س'), findsNWidgets(2));
  });

  testWidgets('scanned products scroll and close by pulling', (tester) async {
    sell([
      'حليب كامل الدسم', 'شاي أسود', 'أرز 1 كغ', 'زيت نباتي', 'قهوة عربية', //
      'مياه معدنية', 'مشروب غازي', 'شوكولا بالحليب', 'ويفر بالبندق',
    ]);
    await open(tester, '/sale/scan');
    await tester.drag(find.text('آخر منتج'), const Offset(0, -80));
    await tester.pumpAndSettle();
    expect(find.text('المنتجات الممسوحة'), findsOneWidget);
    final list = find.byType(ListView);
    await tester.drag(list, const Offset(0, -200));
    await tester.pumpAndSettle();
    expect(find.text('قهوة عربية').hitTestable(), findsOneWidget);
    await tester.drag(list, const Offset(0, 100));
    await tester.pumpAndSettle();
    expect(find.text('المنتجات الممسوحة'), findsOneWidget);
    await tester.drag(list, const Offset(0, 300));
    await tester.pumpAndSettle();
    expect(find.text('المنتجات الممسوحة'), findsOneWidget);
    await tester.drag(list, const Offset(0, 100));
    await tester.pumpAndSettle();
    expect(find.text('آخر منتج'), findsOneWidget);
  });

  testWidgets('ready-made categories can be edited and deleted', (
    tester,
  ) async {
    await open(tester, '/products/categories');
    await tap(tester, find.byTooltip('خيارات الأغذية'));
    await tap(tester, find.text('تعديل التصنيف'));
    await tester.enterText(find.byType(TextField).first, 'مواد غذائية');
    await tester.pumpAndSettle();
    await tap(tester, find.text('حفظ التعديل'));
    expect(top(), '/products/categories');
    expect(find.text('مواد غذائية'), findsOneWidget);

    await tap(tester, find.byTooltip('خيارات المشروبات'));
    await tap(tester, find.text('حذف التصنيف'));
    await tap(tester, find.text('تأكيد الحذف'));
    expect(find.text('المشروبات'), findsNothing);
    expect(find.text('7 تصنيفات'), findsOneWidget);
  });

  testWidgets('each category lists its own products', (tester) async {
    await open(tester, '/products');
    await tap(tester, find.text('المنظفات'));
    expect(find.textContaining(RegExp(r'\d+ منتج')), findsOneWidget);
    expect(find.text('سائل جلي'), findsOneWidget);
    expect(find.text('أرز 1 كغ'), findsNothing);
  });

  testWidgets('shortages can be filtered and sorted', (tester) async {
    await open(tester, '/stock/low');
    await tap(tester, find.byTooltip('تصفية'));
    await tap(tester, find.text('الأغذية'));
    await tap(tester, find.text('عرض النتائج'));
    expect(find.text('سكر أبيض 1 كغ'), findsOneWidget);
    expect(find.text('لبن زبادي'), findsNothing);
    await tap(tester, find.text('حسب الأولوية'));
    await tap(tester, find.text('حسب التصنيف'));
    expect(find.text('الأغذية'), findsOneWidget);
    expect(top(), '/stock/low');
  });

  Finder seen(String text) => find.text(text).hitTestable();
  Finder seenPart(String text) => find.textContaining(text).hitTestable();

  testWidgets('invoice sections slide on one screen', (tester) async {
    await open(tester, '/sales');
    expect(seen('معلّقة (2)'), findsOneWidget);
    await tester.drag(seen('معلّقة (2)'), const Offset(250, 0));
    await tester.pumpAndSettle();
    expect(seen('شراء جديد'), findsOneWidget);
    expect(seen('المستحقات'), findsOneWidget);
    // Dragging the highlight reaches the third section.
    await tester.drag(find.text('المشتريات'), const Offset(-110, 0));
    await tester.pumpAndSettle();
    expect(seen('قيمة المرتجعات'), findsOneWidget);
    expect(top(), '/sales');
    // A filter closes back to its own section.
    await tap(tester, seen('كل الأنواع'));
    await tap(tester, seen('عرض النتائج'));
    expect(seen('قيمة المرتجعات'), findsOneWidget);
    expect(top(), '/sales');
    await tap(tester, seen('المبيعات'));
    expect(seen('معلّقة (2)'), findsOneWidget);
  });

  testWidgets('dates show only for a custom period', (tester) async {
    await open(tester, '/sales');
    await tap(tester, seen('اليوم'));
    expect(find.text('من تاريخ'), findsNothing);
    await tap(tester, seen('فترة مخصصة'));
    expect(seen('من تاريخ'), findsOneWidget);
    await tap(tester, seen('أمس'));
    expect(find.text('من تاريخ'), findsNothing);
    await tap(tester, seen('عرض النتائج'));
    expect(seen('أمس'), findsOneWidget);
  });

  testWidgets('a return is one screen with steps', (tester) async {
    await open(tester, '/sales');
    await tap(tester, seen('مرتجع جديد'));
    await tap(tester, seen('#1041 · أبو سامر الحلبي'));
    expect(seen('الخطوة 2 من 3'), findsOneWidget);
    expect(seen('فاتورة #1041'), findsOneWidget);
    expect(top(), '/returns/sale/invoice');
    // The quantity survives going forward and back.
    await tap(tester, find.byTooltip('زيادة الكمية').hitTestable());
    await tap(tester, seen('متابعة التسوية'));
    expect(seen('الخطوة 3 من 3'), findsOneWidget);
    expect(seen('فاتورة بيع #1041'), findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(seen('الخطوة 2 من 3'), findsOneWidget);
    expect(seen('2'), findsOneWidget);
    await tap(tester, seen('متابعة التسوية'));
    await tap(tester, seen('اعتماد المرتجع'));
    expect(top(), '/returns/done');
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(top(), '/sales');
  });

  testWidgets('an exchange walks through its steps', (tester) async {
    await open(tester, '/returns/exchange/invoice');
    await tap(tester, seen('متابعة'));
    await tap(tester, seen('اختيار المنتج البديل'));
    await tap(tester, seen('حليب كامل الدسم'));
    await tap(tester, seen('اعتماد المنتج'));
    expect(seen('0 ل.س'), findsOneWidget);
    await tap(tester, seen('تغيير المنتج البديل'));
    expect(seen('اعتماد المنتج'), findsOneWidget);
    expect(top(), '/returns/exchange/invoice');
  });

  testWidgets('debtors can be filtered', (tester) async {
    await open(tester, '/debts');
    expect(find.text('محمد الصالح'), findsNothing);
    await tap(tester, seen('النشطون'));
    await tap(tester, seen('المؤرشفون'));
    expect(seen('محمد الصالح'), findsOneWidget);
    expect(find.text('خالد المنجد'), findsNothing);
  });

  testWidgets('debts and payments ask for the debtor', (tester) async {
    await open(tester, '/debts');
    await tap(tester, seen('تسجيل تسديد'));
    // The debtor is chosen inside the sheet, over the debts page.
    expect(top(), '/debts/pay');
    expect(seen('تأكيد التسديد'), findsNothing);
    await tap(tester, seen('محمود إبراهيم').last);
    expect(top(), '/debts/pay');
    expect(seen('500 ل.س'), findsWidgets);
    await tap(tester, seen('تسديد كامل'));
    expect(seen('0 ل.س'), findsOneWidget);
    await tap(tester, seen('تأكيد التسديد'));
    expect(top(), '/debts');
    expect(shop.debtorNamed('محمود إبراهيم')!.balance, 0);
    await tap(tester, seen('تسجيل دين'));
    await tap(tester, seen('أحمد الحسن').last);
    // The debtor card goes back to the list.
    await tap(tester, seen('أحمد الحسن').last);
    await tap(tester, seen('خالد المنجد').last);
    expect(top(), '/debts/add');
    await tester.enterText(find.widgetWithText(TextField, '0').last, '500');
    await tester.pumpAndSettle();
    expect(seen('6,750 ل.س'), findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    await tap(tester, seen('محمد العلي'));
    expect(top(), '/debts/debtor');
    expect(seenPart('4,750'), findsWidgets);
  });

  testWidgets('drop-down fields fill with the choice', (tester) async {
    await open(tester, '/cash/deposit');
    await tap(tester, find.widgetWithText(TextField, 'فراطة'));
    await tap(tester, seen('رأس مال'));
    expect(top(), '/cash/deposit');
    expect(find.widgetWithText(TextField, 'رأس مال'), findsOneWidget);
    await open(tester, '/products/add');
    await tap(tester, find.widgetWithText(TextField, 'قطعة'));
    expect(top(), '/products/unit');
    await tap(tester, seen('غرام'));
    expect(find.widgetWithText(TextField, 'غرام'), findsOneWidget);
  });

  testWidgets('a product picture is added and removed in place', (
    tester,
  ) async {
    await open(tester, '/products/add');
    await tap(tester, seen('+ إضافة صورة'));
    await tap(tester, seen('اختيار من المعرض'));
    expect(top(), '/products/add');
    expect(seen('تمت إضافة الصورة'), findsOneWidget);
    await tap(tester, seen('تغيير الصورة'));
    await tap(tester, seen('إزالة الصورة'));
    expect(seen('+ إضافة صورة'), findsOneWidget);
  });

  testWidgets('everything available can be returned', (tester) async {
    await open(tester, '/returns/sale/items');
    await tap(tester, seen('إرجاع كل الكمية المتاحة'));
    expect(seen('4'), findsOneWidget);
  });

  testWidgets('a purchase is one screen with steps', (tester) async {
    Finder field(String text) => find.widgetWithText(TextField, text);
    await open(tester, '/purchases/new');
    await tap(tester, seen('+ إضافة منتج'));
    expect(top(), '/purchases/new');
    expect(seen('اختيار منتج'), findsOneWidget);
    // Back goes to the step before, not out of the purchase.
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(seen('لا توجد بنود شراء'), findsOneWidget);

    await tap(tester, seen('+ إضافة منتج'));
    await reach(tester, 'عصير برتقال');
    await tap(tester, seen('عصير برتقال'));
    expect(top(), '/purchases/add-item');
    await tester.enterText(field('1'), '20');
    await tester.pumpAndSettle();
    await tap(tester, seen('حفظ البند · 1,000 ل.س'));
    expect(top(), '/purchases/new');
    expect(seen('20 قطعة × 50'), findsOneWidget);

    // A line changes in place.
    await tap(tester, seen('عصير برتقال'));
    await tester.enterText(field('20'), '10');
    await tester.pumpAndSettle();
    await tap(tester, seen('حفظ البند · 500 ل.س'));
    expect(seen('10 قطع × 50'), findsOneWidget);

    await tap(tester, seen('متابعة الدفع'));
    expect(seen('الخطوة 2 من 2'), findsOneWidget);
    expect(seen('125 ل.س'), findsOneWidget);
    await tap(tester, seen('آجل'));
    expect(seen('500 ل.س'), findsWidgets);
    await tap(tester, seen('اعتماد فاتورة الشراء'));
    expect(top(), '/purchases/done');
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(top(), '/');
  });

  testWidgets('a new cost asks about the selling price', (tester) async {
    await open(tester, '/purchases/items');
    await tap(tester, seen('حليب كامل الدسم'));
    await tester.enterText(find.widgetWithText(TextField, '28'), '30');
    await tester.pumpAndSettle();
    await tap(tester, seenPart('حفظ البند'));
    await tap(tester, seen('متابعة الدفع'));
    await tap(tester, seen('اعتماد فاتورة الشراء'));
    expect(top(), '/purchases/cost-change');
    expect(seen('30'), findsOneWidget);
    await tap(tester, seen('اعتماد السعر المختار'));
    expect(top(), '/purchases/done');
    expect(seen('600 ل.س'), findsWidgets);
  });

  testWidgets('screens without a drawn button can be opened', (tester) async {
    Future<void> path(String from, List<String> taps, String to) async {
      await open(tester, from);
      for (final label in taps) {
        if (label != '…' && find.text(label).evaluate().isEmpty) {
          await tester.drag(find.byType(ListView).first, const Offset(0, -900));
          await tester.pumpAndSettle();
        }
        final target = label == '…'
            ? find.byWidgetPredicate(
                (w) => w is AppIconButton && w.icon == AppIcons.more,
              )
            : find.text(label).last;
        await tester.ensureVisible(target);
        await tester.pumpAndSettle();
        await tap(tester, target);
        // A picked file takes a moment to be checked.
        await tester.pump(const Duration(milliseconds: 1100));
        await tester.pumpAndSettle();
      }
      expect(top(), to, reason: '$from $taps');
    }

    const archive = 'أرشفة أو حذف المنتج';
    await path('/products', ['استيراد المنتجات من Excel'], '/import');
    await path('/products', ['المنتجات المؤرشفة'], '/products/archived');
    await path('/products', ['سلة المحذوفات'], '/products/trash');
    await path('/products/details', [
      '…',
      archive,
    ], '/products/archive-blocked');
    await path('/stock/out', [
      'زبدة 200 غ',
      '…',
      archive,
      'أرشفة المنتج',
      'تأكيد الأرشفة',
    ], '/products/archived');
    await path('/stock/out', [
      'راحة بالفستق',
      '…',
      archive,
      'حذف المنتج',
    ], '/products/delete');
    await path('/stock/negative', [
      'تسوية التكلفة المؤقتة',
    ], '/stock/temporary-cost');
    // An invoice with a return has to have that settled first.
    shop.open(
      shop.purchases.value.firstWhere(
        (p) => !p.cancelled && shop.returnsOfPurchase(p).isEmpty,
      ),
    );
    await path('/purchases/invoice', [
      '…',
      'تصحيح الفاتورة',
      'تعديل بند شراء',
    ], '/purchases/edit-item');
    await tester.enterText(
      find.widgetWithText(TextField, '20').hitTestable(),
      '77',
    );
    await tester.pumpAndSettle();
    await tap(tester, seenPart('حفظ'));
    await tap(tester, seen('مراجعة التصحيح'));
    expect(top(), '/purchases/correction-review');
    await path('/purchases/invoice', [
      '…',
      'إلغاء الفاتورة',
    ], '/purchases/cancel');
    await path('/sales/invoice', [
      '…',
      'إزالة الفاتورة من السجل',
    ], '/sales/remove');
    await path('/debts/debtor', ['دين يدوي', 'تصحيح الدين'], '/debts/correct');
    await path('/returns/sale/items', [
      'تفاصيل حالة المنتج',
    ], '/returns/condition');
    await path('/setup', [
      'لديك ترخيص؟ فعّل التطبيق',
      'استيراد ملف الترخيص',
      'dukkani-license.lic',
      'متابعة إعداد المحل',
    ], '/setup/shop');
  });

  testWidgets('an exchange settles by the price of the replacement', (
    tester,
  ) async {
    await open(tester, '/returns/exchange/replacement');
    await tap(tester, seen('معكرونة 500 غ'));
    await tap(tester, seen('اعتماد المنتج'));
    expect(seen('رد فرق الاستبدال'), findsOneWidget);
    expect(seen('10 ل.س'), findsWidgets);
    await tap(tester, seen('تغيير المنتج البديل'));
    await tap(tester, seen('حليب كامل الدسم'));
    await tap(tester, seen('اعتماد المنتج'));
    expect(seen('استبدال دون فرق'), findsOneWidget);
  });

  testWidgets('the condition comes back to the returned product', (
    tester,
  ) async {
    await open(tester, '/returns/condition');
    await tap(tester, seen('تلف بسبب الزبون'));
    await tap(tester, seen('العودة إلى البنود'));
    expect(top(), '/returns/condition');
    await tap(tester, seen('سليم'));
    await tap(tester, seen('العودة إلى البنود'));
    expect(top(), '/');
  });

  testWidgets('the bell dot goes away once all is read', (tester) async {
    await open(tester, '/notifications');
    await tap(tester, seen('تحديد الكل كمقروء'));
    expect(top(), '/');
    expect(unreadNotifications.value, isFalse);
  });

  testWidgets('copying the request code says so', (tester) async {
    String? copied;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        if (call.method == 'Clipboard.setData') {
          copied = (call.arguments as Map)['text'] as String?;
        }
        return null;
      },
    );
    await open(tester, '/license/transfer');
    await tap(tester, seen('نسخ رمز الطلب'));
    expect(copied, startsWith('DK-DEMO'));
    expect(seen('تم النسخ'), findsOneWidget);
    await tester.pump(const Duration(seconds: 3));
    expect(seen('نسخ رمز الطلب'), findsOneWidget);
  });

  testWidgets('the owner changes on the home screen', (tester) async {
    await open(tester, '/shop/edit');
    await tester.enterText(
      find.widgetWithText(TextField, 'رائد الجلاب'),
      'سامي',
    );
    await tap(tester, seen('حفظ التعديلات'));
    expect(seen('سامي'), findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(top(), '/');
    expect(seenPart('، سامي'), findsOneWidget);
  });

  testWidgets('invoice options change the preview', (tester) async {
    await open(tester, '/shop/invoice-design');
    expect(find.text('رائد الجلاب'), findsOneWidget);
    expect(find.text('حمص'), findsNothing);
    await tap(tester, seen('إظهار اسم المالك'));
    await tap(tester, seen('إظهار العنوان'));
    expect(find.text('رائد الجلاب'), findsNothing);
    expect(find.text('حمص'), findsOneWidget);
  });

  testWidgets('back from a deposit returns to the cash screen', (tester) async {
    await open(tester, '/cash');
    for (final label in ['إيداع', 'سحب']) {
      await tap(tester, seen(label));
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(top(), '/cash');
    }
  });

  testWidgets('a switched off count says so', (tester) async {
    await open(tester, '/settings/work-day');
    await tap(tester, find.text('تفعيل جرد الصندوق'));
    await tap(tester, seen('حفظ الإعدادات'));
    await open(tester, '/inventory');
    await tap(tester, seen('جرد الصندوق'));
    expect(seen('جرد الصندوق غير مفعّل'), findsOneWidget);
    await tap(tester, seen('فتح إعدادات الجرد'));
    await tap(tester, find.text('تفعيل جرد الصندوق'));
    await tap(tester, seen('حفظ الإعدادات'));
    expect(seen('مراجعة الفروق'), findsOneWidget);
  });

  testWidgets('setting the shop up is one screen with steps', (tester) async {
    await open(tester, '/setup/shop');
    await tester.enterText(find.byType(TextField).first, 'بقالة الورد');
    await tester.pumpAndSettle();
    await tap(tester, seen('متابعة'));
    expect(top(), '/setup/shop');
    expect(seen('الخطوة 2 من 2'), findsOneWidget);
    expect(seen('سعر الصرف'), findsNothing);
    await tap(tester, seen('الليرة والدولار'));
    expect(seen('سعر الصرف'), findsOneWidget);
    await tap(tester, seen('يدوي'));
    expect(seen('ليرة لكل دولار'), findsOneWidget);
    await tap(tester, seen('الليرة فقط'));
    expect(seen('سعر الصرف'), findsNothing);
    expect(top(), '/setup/shop');
    // Back goes to the first step, which kept the name.
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(seen('بقالة الورد'), findsOneWidget);
    await tap(tester, seen('متابعة'));
    await tap(tester, seen('إكمال الإعداد'));
    expect(top(), '/setup/done');
    expect(seen('بقالة الورد'), findsOneWidget);
  });

  testWidgets('a saved expense shows among its own kind', (tester) async {
    await open(tester, '/expenses');
    await tap(tester, seen('مصروف جديد'));
    await tap(tester, seen('شخصي'));
    expect(top(), '/expenses/add');
    await tester.enterText(find.byType(TextField).first, 'بنزين');
    await tester.pumpAndSettle();
    expect(seen('حفظ المصروف'), findsOneWidget);
    await tester.enterText(find.widgetWithText(TextField, '0'), '120');
    await tester.pumpAndSettle();
    await tap(tester, seen('حفظ المصروف'));
    expect(top(), '/expenses');
    expect(seen('إجمالي المصروفات الشخصية'), findsOneWidget);
    expect(seen('بنزين'), findsOneWidget);
    await tap(tester, seen('مصروفات المحل'));
    expect(seen('إجمالي مصروفات المحل'), findsOneWidget);
  });

  testWidgets('a payment changes its currency in place', (tester) async {
    await open(tester, '/debts/pay');
    await tap(tester, seen('ل.س'));
    await tap(tester, seen('دولار'));
    expect(top(), '/debts/pay');
    await tester.enterText(find.widgetWithText(TextField, '0').last, '10');
    await tester.pumpAndSettle();
    expect(seen('معادل التسديد'), findsOneWidget);
    expect(seen('1,525 ل.س'), findsOneWidget);
    await tap(tester, seen('تسديد كامل'));
    expect(seen('0 ل.س'), findsOneWidget);
  });

  testWidgets('an exchange difference can go to the debt', (tester) async {
    await open(tester, '/returns/exchange/settle');
    final method = find.widgetWithText(TextField, 'نقداً — ليرة سورية');
    await tester.ensureVisible(method);
    await tap(tester, method);
    await tap(tester, seen('دين على الزبون'));
    expect(top(), '/returns/exchange/settle');
    expect(find.text('3 ل.س'), findsNWidgets(2));
  });

  testWidgets('import and counts are steps on one screen', (tester) async {
    await open(tester, '/import');
    await tap(tester, seen('اختيار ملف Excel'));
    await tap(tester, seen('products.xlsx'));
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    final before = shop.activeProducts.length;
    for (final label in [
      'ربط الأعمدة',
      'معاينة البيانات',
      'مراجعة التكرارات',
      'متابعة المراجعة',
      'اعتماد الاختيار',
    ]) {
      await tap(tester, seen(label));
      expect(top(), '/import', reason: label);
    }
    await tap(tester, seen('استيراد المنتجات').last);
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    expect(shop.activeProducts.length, before + 11);
    expect(top(), '/import/result');

    await open(tester, '/inventory/products');
    await tap(tester, seen('بدء الجرد'));
    await tap(tester, seen('مياه معدنية'));
    await tester.enterText(find.widgetWithText(TextField, '0').last, '7');
    await tester.pumpAndSettle();
    await tap(tester, seen('حفظ العد'));
    expect(seen('عد المنتجات'), findsOneWidget);
    final pause = find.text('تعليق الجلسة');
    await tester.ensureVisible(pause);
    await tester.pumpAndSettle();
    await tap(tester, pause);
    await tap(tester, seen('استئناف الجرد'));
    await tap(tester, seen('مراجعة الجرد'));
    await tap(tester, seen('اعتماد الجرد'));
    expect(top(), '/inventory/products-done');
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(top(), '/');
  });
}
