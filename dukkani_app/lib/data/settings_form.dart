import 'package:material_ui/material_ui.dart';

import '../core/remembered.dart';
import '../core/widgets/kit.dart';

/// Settings of a screen. They are kept once the owner saves them; leaving the
/// screen without saving drops the changes.
mixin SettingsForm<T extends StatefulWidget> on State<T> {
  final Map<String, Object> _changes = {};

  /// What is picked now for [key].
  V setting<V extends Object>(String key, V usual) =>
      _changes[key] is V ? _changes[key] as V : recall(key, usual);

  void change(String key, Object value) =>
      setState(() => _changes[key] = value);

  Widget toggle(String key, String label, {bool usual = true}) => SwitchRow(
    label,
    value: setting(key, usual),
    onChanged: (on) => change(key, on),
  );

  void saveSettings({String? to}) {
    _changes.forEach(remember);
    showNote(context, 'حُفظت الإعدادات');
    if (to == null) {
      context.back();
    } else {
      context.go(to);
    }
  }
}
