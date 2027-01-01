import 'dart:io';

import 'package:dukkani/app.dart';
import 'package:dukkani/core/navigation/app_router.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'home_screen_test.dart' show loadFonts;

/// Every screen and sheet must fit small, large and wide devices.
void main() {
  setUpAll(loadFonts);

  test('every path used in the app has a screen', () {
    final pattern = RegExp(r"'(/|/[a-z0-9/_-]*[a-z0-9])'");
    final missing = <String>{
      for (final file in Directory('lib').listSync(recursive: true))
        if (file is File && file.path.endsWith('.dart'))
          for (final match in pattern.allMatches(file.readAsStringSync()))
            // A prefix of open screens counts too, as in `leaving`.
            if (![
              ...appScreens.keys,
              ...appSheets.keys,
            ].any((path) => path.startsWith(match[1]!)))
              '${match[1]} in ${file.path}',
    };
    expect(missing, isEmpty);
  });

  const cases = [
    (Size(320, 568), 1.0, ThemeMode.light),
    (Size(320, 568), 1.3, ThemeMode.light),
    (Size(360, 740), 1.3, ThemeMode.dark),
    (Size(390, 891), 1.0, ThemeMode.dark),
    (Size(430, 932), 1.3, ThemeMode.light),
    (Size(800, 1280), 1.0, ThemeMode.light),
    (Size(891, 390), 1.3, ThemeMode.light),
  ];

  for (final path in [...appScreens.keys, ...appSheets.keys]) {
    testWidgets('fits $path', (tester) async {
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearAllTestValues);
      final problems = <String>[];
      for (final (size, scale, mode) in cases) {
        tester.view.physicalSize = size;
        tester.platformDispatcher.textScaleFactorTestValue = scale;
        await tester.pumpWidget(DukkaniApp(key: UniqueKey(), themeMode: mode));
        await tester.pump();
        if (path != '/') {
          tester
              .state<NavigatorState>(find.byType(Navigator).first)
              .pushNamed(path);
          await tester.pump();
          await tester.pump(const Duration(seconds: 1));
        }
        // Reports every overflow of a frame, not only the first one.
        Object? error;
        while ((error = tester.takeException()) != null) {
          problems.add('$size x$scale: ${'$error'.split('\n').first}');
        }
      }
      await tester.pumpWidget(const SizedBox());
      expect(problems, isEmpty);
    });
  }
}
