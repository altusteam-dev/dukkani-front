import 'package:flutter/widgets.dart';

import '../format.dart';

/// Text fields of a screen, by name. Typing builds the screen again, so totals
/// and buttons follow what is written.
mixin Inputs<T extends StatefulWidget> on State<T> {
  final Map<String, TextEditingController> _inputs = {};

  /// Names that were read before their field was made.
  final Set<String> _readEarly = {};

  /// The field called [name], which starts with [start].
  TextEditingController input(String name, [Object? start]) =>
      _inputs.putIfAbsent(name, () {
        final text = start is num ? money(start) : '${start ?? ''}';
        // A button above the field saw it empty, so build once more.
        if (text.isNotEmpty && _readEarly.contains(name)) {
          WidgetsBinding.instance.addPostFrameCallback((_) => _changed());
        }
        return TextEditingController(text: text)..addListener(_changed);
      });

  void _changed() {
    if (mounted) setState(() {});
  }

  /// What is written in the field called [name].
  String text(String name) {
    final input = _inputs[name];
    if (input == null) _readEarly.add(name);
    return input?.text.trim() ?? '';
  }

  num number(String name) => amountIn(text(name));
  bool has(String name) => text(name).isNotEmpty;

  @override
  void dispose() {
    for (final input in _inputs.values) {
      input.dispose();
    }
    super.dispose();
  }
}
