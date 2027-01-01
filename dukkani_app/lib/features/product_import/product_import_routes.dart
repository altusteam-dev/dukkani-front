import 'package:flutter/widgets.dart';

import 'flows/import_flow.dart';
import 'screens/import_errors_screen.dart';
import 'screens/import_result_screen.dart';

final Map<String, WidgetBuilder> productImportRoutes = {
  '/import': (_) => const ImportFlow(),
  '/import/sheet': (_) => const ImportFlow(step: 1),
  '/import/columns': (_) => const ImportFlow(step: 2),
  '/import/preview': (_) => const ImportFlow(step: 3),
  '/import/duplicates': (_) => const ImportFlow(step: 4),
  '/import/balances': (_) => const ImportFlow(step: 5),
  '/import/errors': (_) => const ImportErrorsScreen(),
  '/import/approve': (_) => const ImportFlow(step: 6),
  '/import/result': (_) => const ImportResultScreen(),
};
