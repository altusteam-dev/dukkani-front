import 'dart:async';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'app_button.dart';

/// Button that copies [text] and says so for a moment.
class CopyButton extends StatefulWidget {
  const CopyButton(
    this.label, {
    super.key,
    required this.text,
    this.kind = AppButtonKind.card,
    this.height = 48,
  });

  final String label;
  final String text;
  final AppButtonKind kind;
  final double height;

  @override
  State<CopyButton> createState() => _CopyButtonState();
}

class _CopyButtonState extends State<CopyButton> {
  Timer? _timer;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _copy() async {
    await Clipboard.setData(ClipboardData(text: widget.text));
    if (!mounted) return;
    _timer?.cancel();
    setState(() {
      _timer = Timer(const Duration(seconds: 2), () {
        if (mounted) setState(() => _timer = null);
      });
    });
  }

  @override
  Widget build(BuildContext context) => AppButton(
    _timer == null ? widget.label : 'تم النسخ',
    kind: widget.kind,
    height: widget.height,
    onTap: _copy,
  );
}
