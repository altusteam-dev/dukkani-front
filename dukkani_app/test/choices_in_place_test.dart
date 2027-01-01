import 'package:dukkani/app.dart';
import 'package:dukkani/core/navigation/app_router.dart';
import 'package:dukkani/core/widgets/kit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'home_screen_test.dart' show loadFonts;

/// Picking any choice changes the content of its page, never the page.
void main() {
  setUpAll(loadFonts);

  String? top() => AppRouteStack.instance.top?.settings.name;

  testWidgets('every choice stays on its page and fits', (tester) async {
    tester.view.physicalSize = const Size(360, 740);
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = 1.3;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearAllTestValues);
    final problems = <String>[];
    var picked = 0;

    for (final path in [...appScreens.keys, ...appSheets.keys]) {
      if (path == '/') continue;
      await tester.pumpWidget(DukkaniApp(key: UniqueKey()));
      await tester.pump();
      tester
          .state<NavigatorState>(find.byType(Navigator).first)
          .pushNamed(path);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      final start = top();

      /// Choices that open a screen of their own are left out.
      List<String> labels() => [
        for (final group in tester.widgetList<ChoiceGroup>(
          find.byType(ChoiceGroup),
        ))
          for (final choice in group.choices)
            if (choice.to == null) choice.label,
        for (final tabs in tester.widgetList<SegmentedTabs>(
          find.byType(SegmentedTabs),
        ))
          for (final tab in tabs.tabs) tab.label,
      ];

      // Choices that appear because of another one are tried too.
      final done = <String>{};
      for (var round = 0; round < 3; round++) {
        for (final label in labels()) {
          if (round > 0 && !done.add('$round$label')) continue;
          final target = find.descendant(
            of: find.byWidgetPredicate(
              (w) => w is ChoiceGroup || w is SegmentedTabs,
            ),
            matching: find.text(label),
          );
          if (target.evaluate().isEmpty) continue;
          await tester.ensureVisible(target.last);
          await tester.pump();
          await tester.tap(target.last, warnIfMissed: false);
          await tester.pump();
          await tester.pump(const Duration(milliseconds: 400));
          picked++;
          if (top() != start) problems.add('$path: $label opens ${top()}');
          Object? error;
          while ((error = tester.takeException()) != null) {
            problems.add('$path: $label: ${'$error'.split('\n').first}');
          }
        }
      }
    }
    await tester.pumpWidget(const SizedBox());
    expect(picked, greaterThan(100));
    expect(problems, isEmpty);
  });
}
