import 'package:material_ui/material_ui.dart';

import '../remembered.dart';
import 'app_cards.dart';
import 'app_form.dart';

/// Content that follows a choice without leaving the page: when [value]
/// changes, the old content fades into the new one and the height follows.
class InPlace extends StatelessWidget {
  const InPlace({super.key, required this.value, required this.child});

  static const _duration = Duration(milliseconds: 240);

  final Object value;

  /// Null leaves nothing in the place.
  final Widget? child;

  @override
  Widget build(BuildContext context) => AnimatedSize(
    duration: _duration,
    curve: Curves.easeOutCubic,
    alignment: Alignment.topCenter,
    child: AnimatedSwitcher(
      duration: _duration,
      // The old content leaves at once and takes no height.
      reverseDuration: const Duration(milliseconds: 120),
      switchInCurve: Curves.easeOut,
      switchOutCurve: Curves.easeIn,
      layoutBuilder: (current, previous) => Stack(
        fit: StackFit.passthrough,
        children: [
          for (final old in previous)
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: IgnorePointer(child: ExcludeSemantics(child: old)),
            ),
          ?current,
        ],
      ),
      child: KeyedSubtree(
        key: ValueKey(value),
        child: child ?? const SizedBox(width: double.infinity),
      ),
    ),
  );
}

/// Choices over content that follows them in place.
class ChoiceView extends StatefulWidget {
  const ChoiceView(
    this.labels, {
    super.key,
    this.selected = 0,
    this.columns = 2,
    this.gap = 6,
    this.space = 12,
    this.onChanged,
    this.keep,
    required this.builder,
  });

  final ValueChanged<int>? onChanged;

  /// Name to remember the chosen index under, for settings.
  final String? keep;

  final List<String> labels;
  final int selected;
  final int columns;
  final double gap;

  /// Space between the choices and the content.
  final double space;

  /// Content of the choice at this index, or null for none.
  final Widget? Function(int index) builder;

  @override
  State<ChoiceView> createState() => _ChoiceViewState();
}

class _ChoiceViewState extends State<ChoiceView> {
  late int _selected = recall(widget.keep, widget.selected);

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      ChoiceGroup(
        [for (final label in widget.labels) Choice(label)],
        selected: _selected,
        columns: widget.columns,
        gap: widget.gap,
        keep: widget.keep,
        onChanged: (index) {
          setState(() => _selected = index);
          widget.onChanged?.call(index);
        },
      ),
      Gap(widget.space),
      InPlace(value: _selected, child: widget.builder(_selected)),
    ],
  );
}

/// A group of widgets under one another, for [InPlace] and [ChoiceView].
class Stacked extends StatelessWidget {
  const Stacked(this.children, {super.key});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: children,
  );
}
