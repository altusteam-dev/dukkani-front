import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_text.dart';

/// Tabs over contents on the same page. The highlight and the content follow
/// the finger, then settle on the nearest tab.
class SlidingTabs extends StatefulWidget {
  const SlidingTabs({
    super.key,
    required this.labels,
    required this.children,
    this.initial = 0,
    this.gap = 16,
    this.onChanged,
  }) : fill = false,
       margin = 0,
       controller = null;

  /// Fills the rest of the screen, so each child can be a list of its own.
  /// [margin] keeps the tabs away from the edges.
  const SlidingTabs.fill({
    super.key,
    required this.labels,
    required this.children,
    this.initial = 0,
    this.gap = 12,
    this.margin = 0,
    this.controller,
    this.onChanged,
  }) : fill = true;

  final List<String> labels;
  final List<Widget> children;
  final int initial;

  /// Space between the tabs and the content.
  final double gap;
  final bool fill;
  final double margin;

  /// Moves the tabs from outside. Also follows the user's choice.
  final ValueNotifier<int>? controller;
  final ValueChanged<int>? onChanged;

  @override
  State<SlidingTabs> createState() => _SlidingTabsState();
}

class _SlidingTabsState extends State<SlidingTabs>
    with SingleTickerProviderStateMixin {
  late int _selected = widget.initial;

  int get _count => widget.labels.length;

  /// Space between two contents while they move. Full pages carry their own
  /// margins.
  double get _pageGap => widget.fill ? 0 : 24;

  /// 0 shows the first tab, 1 the second and so on.
  late final _position = AnimationController(
    vsync: this,
    upperBound: _count - 1,
    value: widget.initial.toDouble(),
    duration: const Duration(milliseconds: 260),
  );

  @override
  void initState() {
    super.initState();
    widget.controller?.addListener(_follow);
  }

  @override
  void dispose() {
    widget.controller?.removeListener(_follow);
    _position.dispose();
    super.dispose();
  }

  void _follow() {
    final index = widget.controller!.value;
    if (index != _selected) _settle(index);
  }

  void _settle(int index) {
    _position.animateTo(index.toDouble(), curve: Curves.easeOutCubic);
    if (index == _selected) return;
    setState(() => _selected = index);
    widget.controller?.value = index;
    widget.onChanged?.call(index);
  }

  /// [sign] tells which way a drag to the right moves the position.
  Widget _draggable({
    required double extent,
    required int sign,
    required Widget child,
  }) => GestureDetector(
    behavior: HitTestBehavior.opaque,
    onHorizontalDragStart: (_) => _position.stop(),
    onHorizontalDragUpdate: (details) =>
        _position.value += sign * details.delta.dx / extent,
    onHorizontalDragCancel: () => _settle(_position.value.round()),
    onHorizontalDragEnd: (details) {
      final speed = sign * (details.primaryVelocity ?? 0);
      final position = _position.value;
      _settle(
        speed.abs() > 300
            ? (speed > 0 ? position.ceil() : position.floor())
            : position.round(),
      );
    },
    child: child,
  );

  @override
  Widget build(BuildContext context) {
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        // The content moves with the finger, so it runs the other way.
        final content = _draggable(
          extent: width,
          sign: isRtl ? 1 : -1,
          child: _content(width, isRtl),
        );
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: widget.margin),
              // The first tab sits on the right in Arabic.
              child: _draggable(
                extent: (width - 2 * widget.margin) / _count,
                sign: isRtl ? -1 : 1,
                child: _tabs(context),
              ),
            ),
            SizedBox(height: widget.gap),
            if (widget.fill) Expanded(child: content) else content,
          ],
        );
      },
    );
  }

  Widget _tabs(BuildContext context) {
    final colors = context.colors;
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: colors.neutral,
        borderRadius: BorderRadius.circular(15),
      ),
      child: AnimatedBuilder(
        animation: _position,
        builder: (context, _) => Stack(
          children: [
            Positioned.fill(
              child: Align(
                alignment: AlignmentDirectional(
                  _position.value / (_count - 1) * 2 - 1,
                  0,
                ),
                child: FractionallySizedBox(
                  widthFactor: 1 / _count,
                  heightFactor: 1,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: colors.card,
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ),
            Row(
              children: [
                for (final (i, label) in widget.labels.indexed)
                  Expanded(
                    child: Semantics(
                      button: true,
                      selected: i == _selected,
                      child: GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () => _settle(i),
                        child: Text(
                          label,
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          style:
                              (i == _selected ? AppText.bold : AppText.medium)(
                                14,
                                line: 36,
                                color: Color.lerp(
                                  colors.onSelected,
                                  colors.textHint,
                                  (_position.value - i).abs().clamp(0, 1),
                                ),
                              ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _content(double width, bool isRtl) {
    final direction = isRtl ? -1 : 1;
    Widget page(int index, Widget child) => AnimatedBuilder(
      animation: _position,
      builder: (context, child) {
        final offset = index - _position.value;
        return Transform.translate(
          offset: Offset(offset * direction * (width + _pageGap), 0),
          child: Visibility.maintain(visible: offset.abs() < 1, child: child!),
        );
      },
      child: ExcludeSemantics(
        excluding: index != _selected,
        child: ExcludeFocus(excluding: index != _selected, child: child),
      ),
    );
    return ClipRect(
      child: Stack(
        fit: widget.fill ? StackFit.expand : StackFit.loose,
        children: [
          for (final (i, child) in widget.children.indexed) page(i, child),
        ],
      ),
    );
  }
}
