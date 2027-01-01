import 'package:dukkani/app.dart';
import 'package:dukkani/core/navigation/app_navigation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('splash to home through a new shop', (tester) async {
    tester.view.physicalSize = const Size(390, 891);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    String? top() => AppRouteStack.instance.top?.settings.name;
    Future<void> tap(String label) async {
      await tester.tap(find.text(label));
      await tester.pumpAndSettle();
    }

    await tester.pumpWidget(const DukkaniApp(initialRoute: '/setup/splash'));
    expect(top(), '/setup/splash');
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
    expect(top(), '/setup');

    await tap('إنشاء محل جديد');
    await tap('متابعة');
    expect(top(), '/setup/shop', reason: 'the shop name is required');
    await tester.enterText(find.byType(TextField).first, 'محل النمر');
    await tester.pumpAndSettle();
    await tap('متابعة');
    await tap('إكمال الإعداد');
    await tap('ابدأ باستخدام دكاني');
    expect(top(), '/');
  });
}
