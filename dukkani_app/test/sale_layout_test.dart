import 'package:dukkani/app.dart';
import 'package:dukkani/features/notifications/notification_routes.dart';
import 'package:dukkani/features/sale/sale_routes.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Future<void> loadFonts() async {
  final loader = FontLoader('ThmanyahSans');
  for (final weight in ['Regular', 'Medium', 'Bold', 'Black']) {
    loader.addFont(rootBundle.load('assets/fonts/thmanyahsans-$weight.otf'));
  }
  await loader.load();
}

void main() {
  setUpAll(loadFonts);

  // Overflow raises an exception, which fails these tests.
  final paths = [
    ...saleRoutes.keys,
    ...saleSheets.keys,
    ...notificationRoutes.keys,
  ];
  for (final (size, scale) in const [
    (Size(320, 568), 1.0),
    (Size(320, 568), 2.0),
    (Size(390, 891), 1.0),
    (Size(390, 891), 2.0),
    (Size(800, 1280), 1.0),
    (Size(891, 390), 2.0),
  ]) {
    testWidgets('sale screens fit $size, font x$scale', (tester) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      tester.platformDispatcher.textScaleFactorTestValue = scale;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearAllTestValues);

      await tester.pumpWidget(const DukkaniApp());
      await tester.pumpAndSettle();
      final navigator = tester.state<NavigatorState>(find.byType(Navigator));
      for (final path in paths) {
        navigator.pushNamed(path);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull, reason: path);
        navigator.pop();
        await tester.pumpAndSettle();
      }
      navigator.pushNamed('/sale/scan');
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 1500));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('عرض الكل').last);
      await tester.tap(find.text('عرض الكل').last);
      await tester.pumpAndSettle();
      expect(find.text('المنتجات الممسوحة'), findsOneWidget);
    });
  }
}
