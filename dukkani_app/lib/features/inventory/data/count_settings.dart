import 'package:flutter/foundation.dart';

/// Which counts are switched on in the settings, kept in memory until the
/// database exists.
typedef CountSettings = ({bool cash, bool products});

final countSettings = ValueNotifier<CountSettings>((
  cash: true,
  products: true,
));
