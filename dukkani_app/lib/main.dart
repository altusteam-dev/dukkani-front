import 'package:flutter/widgets.dart';

import 'app.dart';

/// Opens with the splash and first-run screens, as in the design. Pass `'/'`
/// instead to start at home once the shop is set up.
void main() => runApp(const DukkaniApp(initialRoute: '/setup/splash'));
