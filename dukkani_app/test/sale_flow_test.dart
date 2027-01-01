import 'package:dukkani/app.dart';
import 'package:dukkani/core/navigation/app_navigation.dart';
import 'package:dukkani/core/widgets/kit.dart';
import 'package:dukkani/data/shop.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'sale_layout_test.dart' show loadFonts;

void main() {
  setUpAll(loadFonts);

  Future<void> start(WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 891);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const DukkaniApp());
    await tester.pumpAndSettle();
  }

  /// Leaves only home open, because the route list outlives each test.
  Future<void> finish(WidgetTester tester) async {
    tester
        .state<NavigatorState>(find.byType(Navigator))
        .popUntil((route) => route.isFirst);
    await tester.pumpAndSettle();
  }

  String? current() => AppRouteStack.instance.top?.settings.name;

  Future<void> tap(WidgetTester tester, String label) async {
    final target = find.text(label).last;
    await tester.ensureVisible(target);
    await tester.pumpAndSettle();
    await tester.tap(target);
    await tester.pumpAndSettle();
    // The stand-in for the camera reads one product by itself.
    if (current() == '/sale/scan') {
      await tester.pump(const Duration(milliseconds: 1500));
      await tester.pumpAndSettle();
    }
  }

  Future<void> steps(WidgetTester tester, List<(String, String)> taps) async {
    for (final (label, path) in taps) {
      await tap(tester, label);
      expect(current(), path, reason: label);
    }
  }

  const toCheckout = [
    ('مسح الباركود', '/sale/scan'),
    ('متابعة البيع', '/sale/review'),
    ('متابعة للدفع', '/sale/checkout'),
  ];

  testWidgets('cash sale, from home and back', (tester) async {
    await start(tester);
    await steps(tester, const [
      ...toCheckout,
      ('إكرامية اختيارية', '/sale/tip'),
      ('تأكيد', '/sale/checkout'),
      ('إضافة وسيلة قبض ثانية', '/sale/checkout'),
      ('إزالة وسيلة القبض الثانية', '/sale/checkout'),
      ('إضافة وسيلة قبض ثانية', '/sale/checkout'),
      ('اعتماد الفاتورة', '/sale/success'),
      ('العودة إلى الرئيسية', '/'),
    ]);
    await finish(tester);
  });

  testWidgets('debt sale with a new debtor', (tester) async {
    await start(tester);
    await steps(tester, const [
      ...toCheckout,
      ('دين', '/sale/checkout'),
      ('اختيار المدين', '/sale/debtor'),
      ('إضافة مدين جديد', '/sale/debtor/new'),
    ]);
    await tester.enterText(find.byType(TextField).first, 'سامر الجديد');
    await tester.pumpAndSettle();
    await steps(tester, const [('حفظ واختيار المدين', '/sale/checkout')]);
    // The new debtor owes this invoice only.
    expect(find.text('سامر الجديد'), findsOneWidget);
    expect(find.text('35 ل.س'), findsNWidgets(3));
    await steps(tester, const [('اعتماد الفاتورة', '/sale/success/debt')]);
    expect(find.text('دين كامل · 35 ل.س'), findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(current(), '/');
    await finish(tester);
  });

  testWidgets('partial sale', (tester) async {
    await start(tester);
    await steps(tester, const [
      ...toCheckout,
      ('جزئي', '/sale/checkout'),
      ('اختيار المدين', '/sale/debtor'),
      ('خالد المنجد', '/sale/checkout'),
    ]);
    await tester.enterText(find.byType(TextField).last, '10');
    await tester.pumpAndSettle();
    expect(find.text('6,275 ل.س'), findsOneWidget);
    await steps(tester, const [('اعتماد الفاتورة', '/sale/success/partial')]);
    await finish(tester);
  });

  testWidgets('dollar and Sham Cash sales', (tester) async {
    await start(tester);
    await steps(tester, toCheckout);
    await tap(tester, 'شام كاش');
    expect(find.text('وصول الحوالة'), findsOneWidget);
    await tap(tester, 'نقداً');
    expect(find.text('وصول الحوالة'), findsNothing);
    await tap(tester, 'ليرة سورية');
    await tap(tester, 'دولار');
    expect(find.text('المستحق بالدولار'), findsOneWidget);
    expect(current(), '/sale/checkout');
    await tap(tester, 'اعتماد الفاتورة');
    expect(current(), '/sale/success/dollar');
    await finish(tester);
  });

  testWidgets('editing the invoice', (tester) async {
    await start(tester);
    await steps(tester, const [
      ('مسح الباركود', '/sale/scan'),
      ('حليب كامل الدسم', '/sale/edit-item'),
      ('حفظ التعديل', '/sale/scan'),
      ('متابعة البيع', '/sale/review'),
      ('إضافة خصم', '/sale/discount'),
      ('تطبيق الخصم', '/sale/review'),
    ]);
    await finish(tester);
  });

  testWidgets('typing a barcode', (tester) async {
    await start(tester);
    await tap(tester, 'مسح الباركود');
    await tester.tap(find.byTooltip('إدخال الباركود يدوياً'));
    await tester.pumpAndSettle();
    expect(current(), '/sale/enter-barcode');
    await tester.enterText(find.byType(TextField), '123');
    await tap(tester, 'بحث عن المنتج');
    expect(current(), '/sale/unknown-barcode');
    await tap(tester, 'متابعة المسح');
    expect(current(), '/sale/scan');
    await tester.tap(find.byTooltip('إدخال الباركود يدوياً'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), '6291041500213');
    await tap(tester, 'بحث عن المنتج');
    // It counts as scanned.
    expect(current(), '/sale/scan');
    expect(shop.draft.value.pieces, greaterThan(1));
    await finish(tester);
  });
}
