import 'package:flutter/widgets.dart';

import 'screens/statement_period_screen.dart';
import 'screens/statement_preview_screen.dart';
import 'screens/statement_screen.dart';

final Map<String, WidgetBuilder> statementRoutes = {
  '/statement': (_) => const StatementScreen(),
  '/statement/period': (_) => const StatementPeriodScreen(),
  '/statement/preview': (_) => const StatementPreviewScreen(),
};
