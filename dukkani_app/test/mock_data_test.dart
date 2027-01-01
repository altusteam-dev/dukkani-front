import 'package:dukkani/app.dart';
import 'package:dukkani/core/widgets/kit.dart';
import 'package:dukkani/data/shop.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// What is done on a screen really changes the shop in memory.
void main() {
  String? top() => AppRouteStack.instance.top?.settings.name;

  Future<void> open(WidgetTester tester, String path) async {
    tester.view.physicalSize = const Size(390, 891);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(DukkaniApp(key: UniqueKey()));
    await tester.pumpAndSettle();
    tester.state<NavigatorState>(find.byType(Navigator)).pushNamed(path);
    await tester.pumpAndSettle();
  }

  Future<void> tap(WidgetTester tester, String label) async {
    final target = find.text(label).hitTestable().last;
    await tester.ensureVisible(target);
    await tester.pumpAndSettle();
    await tester.tap(target);
    await tester.pumpAndSettle();
  }

  /// Until work that takes a moment is over.
  Future<void> wait(WidgetTester tester, int milliseconds) async {
    await tester.pump(Duration(milliseconds: milliseconds));
    await tester.pumpAndSettle();
  }

  testWidgets('a deposit and a withdrawal change the balance', (tester) async {
    final before = shop.balance(Account.pounds);
    await open(tester, '/cash/deposit');
    await tester.enterText(find.byType(TextField).first, '500');
    await tester.pumpAndSettle();
    await tap(tester, 'تأكيد الإيداع');
    expect(top(), '/cash');
    expect(shop.balance(Account.pounds), before + 500);

    await open(tester, '/cash/withdraw');
    await tester.enterText(find.byType(TextField).first, '200');
    await tester.pumpAndSettle();
    await tap(tester, 'تأكيد السحب');
    expect(shop.balance(Account.pounds), before + 300);
  });

  testWidgets('a withdrawal above the balance is refused', (tester) async {
    final before = shop.balance(Account.pounds);
    await open(tester, '/cash/withdraw');
    await tester.enterText(find.byType(TextField).first, '9999999');
    await tester.pumpAndSettle();
    await tap(tester, 'تأكيد السحب');
    expect(top(), '/cash/withdraw');
    expect(shop.balance(Account.pounds), before);
  });

  testWidgets('a backup brings back what it holds', (tester) async {
    final product = shop.activeProducts.first;
    num stock() => shop.productById(product.id)!.stock;
    await open(tester, '/backup/create');
    await tap(tester, 'إنشاء النسخة');
    await wait(tester, 1100);
    expect(top(), '/backup/done');
    final file = shop.lastBackup!;

    shop.moveStock(product.id, 9, 'تجربة', cost: product.cost);
    expect(stock(), product.stock + 9);

    await open(tester, '/backup/restore');
    await tap(tester, 'اختيار ملف النسخة');
    await tap(tester, '${file.fileName} · ${file.label}');
    await wait(tester, 1100);
    await tap(tester, 'تأكيد الاستعادة');
    await wait(tester, 3300);
    expect(top(), '/backup/restored');
    expect(stock(), product.stock);
    await tap(tester, 'العودة إلى الرئيسية');
    expect(top(), '/');
  });

  testWidgets('a broken backup changes nothing', (tester) async {
    final count = shop.activeProducts.length;
    await open(tester, '/backup/restore');
    await tap(tester, 'اختيار ملف النسخة');
    await tap(tester, 'ملف تالف.dkn');
    await wait(tester, 1100);
    expect(top(), '/backup/restore-failed');
    expect(shop.activeProducts.length, count);
  });

  testWidgets('a licence file is checked', (tester) async {
    for (final (file, path) in [
      ('ترخيص جهاز آخر.lic', '/license/failed'),
      ('dukkani-license.lic', '/license/done'),
    ]) {
      await open(tester, '/license/request');
      await tap(tester, 'استيراد ملف الترخيص');
      await tap(tester, file);
      await wait(tester, 1100);
      expect(top(), path, reason: file);
    }
    expect(shop.licensed.value, isTrue);
  });

  testWidgets('a sale takes stock and adds to the drawer', (tester) async {
    final product = shop.activeProducts.firstWhere((p) => p.stock > 5);
    final cash = shop.balance(Account.pounds);
    final sales = shop.sales.value.length;
    shop.draft.value = shop.draft.value.scan(product).scan(product);
    await open(tester, '/sale/checkout');
    await tap(tester, 'اعتماد الفاتورة');
    expect(top(), '/sale/success');
    expect(shop.sales.value.length, sales + 1);
    expect(shop.productById(product.id)!.stock, product.stock - 2);
    expect(shop.balance(Account.pounds), cash + product.price * 2);
    expect(shop.draft.value.isEmpty, isTrue);
  });
}
