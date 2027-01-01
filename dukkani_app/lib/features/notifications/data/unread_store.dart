import 'package:flutter/foundation.dart';

/// Whether the bell on the home screen shows its dot. Kept in memory until the
/// database exists.
final unreadNotifications = ValueNotifier(true);
