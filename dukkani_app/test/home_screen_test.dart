import 'package:dukkani/app.dart';
import 'package:dukkani/core/theme/app_theme.dart';
import 'package:dukkani/core/widgets/app_bottom_nav.dart';
import 'package:dukkani/features/home/home_screen.dart';
import 'package:dukkani/features/home/models/home_data.dart';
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

const _data = HomeData(
  greeting: 'مرحباً',
  shopName: 'محل النمر',
  dateLabel: 'الجمعة، 11 ديسمبر',
  hasUnreadNotifications: true,
  usdRate: '152.50',
  usdRateUpdatedAt: '10:40',
  latestInvoices: [
    InvoiceSummary(
      number: '1042',
      customer: 'بيع مباشر',
      time: '10:45 ص',
      amount: '450',
      status: PaymentStatus.paid,
    ),
    InvoiceSummary(
      number: '1041',
      customer: 'أبو سامر الحلبي',
      time: '10:12 ص',
      amount: '1,285',
      status: PaymentStatus.partial,
    ),
  ],
);

void main() {
  setUpAll(loadFonts);

  // Overflow raises an exception, which fails these tests.
  for (final mode in [ThemeMode.light, ThemeMode.dark]) {
    for (final size in const [
      Size(320, 568),
      Size(360, 740),
      Size(390, 891),
      Size(430, 932),
      Size(800, 1280),
      Size(891, 390),
    ]) {
      for (final scale in [1.0, 2.0]) {
        testWidgets('fits $size, ${mode.name}, font x$scale', (tester) async {
          tester.view.physicalSize = size;
          tester.view.devicePixelRatio = 1;
          tester.platformDispatcher.textScaleFactorTestValue = scale;
          addTearDown(tester.view.reset);
          addTearDown(tester.platformDispatcher.clearAllTestValues);

          await tester.pumpWidget(DukkaniApp(themeMode: mode));
          await tester.pumpAndSettle();
          await tester.scrollUntilVisible(
            find.text('خالد المنجد'),
            100,
            scrollable: find.byType(Scrollable).first,
          );
          expect(find.text('خالد المنجد'), findsOneWidget);
          expect(
            Directionality.of(tester.element(find.text('خالد المنجد'))),
            TextDirection.rtl,
          );
        });
      }
    }
  }

  testWidgets('reports taps', (tester) async {
    tester.view.physicalSize = const Size(390, 891);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final actions = <HomeAction>[];
    final tabs = <AppTab>[];
    final invoices = <String>[];
    final semantics = tester.ensureSemantics();
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        locale: const Locale('ar'),
        supportedLocales: const [Locale('ar')],
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        home: HomeScreen(
          data: _data,
          onAction: actions.add,
          onTabSelected: tabs.add,
          onInvoiceTap: (i) => invoices.add(i.number),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.bySemanticsLabel(RegExp('^الإشعارات')));
    for (final label in [
      'مسح الباركود',
      'سعر الدولار الآن',
      'فاتورة يدوية',
      'عرض الكل',
      'أبو سامر الحلبي',
    ]) {
      await tester.tap(find.text(label));
    }
    for (final tab in AppTab.values) {
      await tester.tap(find.bySemanticsLabel(tab.label).last);
    }

    expect(actions, HomeAction.values);
    expect(invoices, ['1041']);
    expect(tabs, AppTab.values);
    semantics.dispose();
  });
}
