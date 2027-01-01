import 'package:flutter/foundation.dart';

/// Values of the settings forms by name, such as 'stock.alert'. Kept in memory
/// until the database exists.
final remembered = ValueNotifier<Map<String, Object>>({});

/// The value kept under [key], or [otherwise] when there is none.
T recall<T extends Object>(String? key, T otherwise) =>
    remembered.value[key] is T ? remembered.value[key] as T : otherwise;

/// Does nothing without a [key].
void remember(String? key, Object value) {
  if (key != null) remembered.value = {...remembered.value, key: value};
}
