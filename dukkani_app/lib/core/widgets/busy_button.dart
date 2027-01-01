import 'package:material_ui/material_ui.dart';

import 'app_button.dart';
import 'progress_run.dart';

/// Button of something that takes a moment. [onTap] calls the function it gets
/// when the work starts. From then until it ends the button says [busy] and
/// can't be tapped again.
class BusyButton extends StatefulWidget {
  const BusyButton(
    this.label, {
    super.key,
    required this.busy,
    required this.onTap,
    this.kind = AppButtonKind.primary,
    this.height = 52,
    this.enabled = true,
  });

  final String label;
  final String busy;
  final Future<void> Function(VoidCallback start) onTap;
  final AppButtonKind kind;
  final double height;
  final bool enabled;

  @override
  State<BusyButton> createState() => _BusyButtonState();
}

class _BusyButtonState extends State<BusyButton> {
  bool _busy = false;

  void _start() {
    if (mounted) setState(() => _busy = true);
  }

  Future<void> _run() async {
    await widget.onTap(_start);
    if (mounted) setState(() => _busy = false);
  }

  @override
  Widget build(BuildContext context) => Stack(
    children: [
      AnimatedOpacity(
        opacity: _busy ? .75 : 1,
        duration: const Duration(milliseconds: 160),
        child: IgnorePointer(
          ignoring: _busy,
          child: AppButton(
            _busy ? widget.busy : widget.label,
            kind: widget.kind,
            height: widget.height,
            enabled: widget.enabled,
            onTap: _run,
          ),
        ),
      ),
      if (_busy)
        const Positioned(left: 14, right: 14, bottom: 5, child: RunningLine()),
    ],
  );
}
