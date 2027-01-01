import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import 'app_cards.dart';

/// Runs from 0 to 1 once, then calls [onDone]. Stands in for work that reports
/// its progress. Leaving is blocked until it ends.
class ProgressRun extends StatefulWidget {
  const ProgressRun({
    super.key,
    required this.builder,
    required this.onDone,
    this.duration = const Duration(milliseconds: 3200),
  });

  final Widget Function(BuildContext context, double value) builder;
  final VoidCallback onDone;
  final Duration duration;

  @override
  State<ProgressRun> createState() => _ProgressRunState();
}

class _ProgressRunState extends State<ProgressRun>
    with SingleTickerProviderStateMixin {
  late final _run = AnimationController(vsync: this, duration: widget.duration)
    ..addStatusListener((status) {
      if (status.isCompleted && mounted) widget.onDone();
    })
    ..forward();

  @override
  void dispose() {
    _run.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: false,
    child: AnimatedBuilder(
      animation: _run,
      builder: (context, _) => widget.builder(context, _run.value),
    ),
  );
}

/// Steps of a [ProgressRun], each waiting, running or done at [value].
List<RowData> progressSteps(List<String> steps, double value) => [
  for (final (index, step) in steps.indexed)
    RowData(
      step,
      value: value >= (index + 1) / steps.length
          ? 'تم'
          : value >= index / steps.length
          ? 'جارٍ'
          : 'بانتظار',
    ),
];

/// Thin line that fills once while something short is running.
class RunningLine extends StatelessWidget {
  const RunningLine({super.key});

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder(
    tween: Tween(begin: 0.0, end: 1.0),
    duration: const Duration(milliseconds: 1000),
    curve: Curves.easeInOut,
    builder: (context, value, _) => LinearProgressIndicator(
      value: value,
      minHeight: 3,
      color: context.colors.textPrimary,
      backgroundColor: Colors.transparent,
      borderRadius: BorderRadius.circular(2),
    ),
  );
}
