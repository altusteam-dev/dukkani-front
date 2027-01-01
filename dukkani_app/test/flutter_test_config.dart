import 'dart:async';

import 'package:dukkani/core/motion.dart';
import 'package:dukkani/core/theme/app_theme_mode.dart';
import 'package:dukkani/data/shop.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// Runs around every test file: the day of the design, sample content again
/// before each test, and no animation that never ends.
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  clock = () => DateTime(2026, 12, 11, 11);
  endlessMotion = false;
  setUp(() {
    shop.reset();
    appThemeMode.value = ThemeMode.system;
  });
  await testMain();
}
