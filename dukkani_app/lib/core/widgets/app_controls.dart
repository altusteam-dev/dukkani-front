import 'package:material_ui/material_ui.dart';

import '../navigation/app_navigation.dart';
import '../theme/app_colors.dart';
import '../theme/app_text.dart';
import 'app_button.dart';
import 'app_form.dart';
import 'app_icon.dart';
import 'tap_surface.dart';

/// Small button that sits next to a title or in a grid.
class CompactButton extends StatelessWidget {
  const CompactButton(
    this.label, {
    super.key,
    this.icon,
    this.to,
    this.onTap,
    this.kind = AppButtonKind.primary,
    this.height = 42,
    this.iconSize = 20,
    this.bold = false,
    this.wide = false,
    this.balanced = false,
  });

  final String label;
  final AppIcons? icon;
  final String? to;
  final VoidCallback? onTap;
  final AppButtonKind kind;
  final double height;
  final double iconSize;
  final bool bold;

  /// Fills its column and pins the icon to the edge.
  final bool wide;

  /// Centres the label in the whole button, not beside the icon.
  final bool balanced;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final path = to;
    final (background, foreground) = switch (kind) {
      AppButtonKind.primary => (colors.brand, colors.onBrand),
      AppButtonKind.neutral => (colors.neutral, colors.textPrimary),
      _ => (colors.card, colors.textPrimary),
    };
    return TapSurface(
      color: background,
      radius: 14,
      onTap: onTap ?? (path == null ? () {} : () => context.go(path)),
      child: Container(
        height: height,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Row(
          mainAxisSize: wide ? MainAxisSize.max : MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 8,
          children: [
            if (icon != null) AppIcon(icon!, size: iconSize, color: foreground),
            Flexible(
              fit: wide ? FlexFit.tight : FlexFit.loose,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  label,
                  style: (bold ? AppText.bold : AppText.medium)(
                    14,
                    line: 24,
                    color: foreground,
                  ),
                ),
              ),
            ),
            if (balanced) SizedBox(width: iconSize),
          ],
        ),
      ),
    );
  }
}

/// Small filter above a list.
class FilterButton extends StatelessWidget {
  const FilterButton(
    this.label, {
    super.key,
    required this.icon,
    this.to,
    this.onTap,
    this.highlighted = false,
    this.height = 38,
    this.iconSize = 16,
    this.width,
    this.iconLast = false,
  });

  final String label;
  final AppIcons icon;
  final String? to;
  final VoidCallback? onTap;
  final bool highlighted;
  final double? width;

  /// Puts the icon after the label.
  final bool iconLast;
  final double height;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final path = to;
    final color = highlighted ? colors.onSelected : colors.textPrimary;
    return TapSurface(
      color: highlighted ? colors.brandSoft : colors.card,
      radius: 12,
      onTap: onTap ?? (path == null ? () {} : () => context.go(path)),
      child: Container(
        height: height,
        width: width,
        padding: const EdgeInsets.symmetric(horizontal: 9),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          spacing: 7,
          children: [
            if (!iconLast) AppIcon(icon, size: iconSize, color: color),
            Flexible(
              fit: iconLast ? FlexFit.tight : FlexFit.loose,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: iconLast
                    ? AlignmentDirectional.centerStart
                    : Alignment.center,
                child: Text(
                  label,
                  style: AppText.medium(12, line: 24, color: color),
                ),
              ),
            ),
            if (iconLast) AppIcon(icon, size: iconSize, color: color),
          ],
        ),
      ),
    );
  }
}

/// Track with equal tabs. A [Choice] with a path opens a sibling screen.
class SegmentedTabs extends StatefulWidget {
  const SegmentedTabs(
    this.tabs, {
    super.key,
    this.selected = 0,
    this.checked = false,
    this.onChanged,
  });

  final List<Choice> tabs;
  final int selected;

  /// Shows a check mark on the active tab.
  final bool checked;
  final ValueChanged<int>? onChanged;

  @override
  State<SegmentedTabs> createState() => _SegmentedTabsState();
}

class _SegmentedTabsState extends State<SegmentedTabs> {
  late int _selected = widget.selected;

  void _select(int index) {
    setState(() => _selected = index);
    widget.onChanged?.call(index);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: colors.neutral,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        spacing: 4,
        children: [
          for (final (i, tab) in widget.tabs.indexed)
            Expanded(
              child: Semantics(
                selected: i == _selected,
                child: TapSurface(
                  color: i == _selected ? colors.card : colors.neutral,
                  radius: 12,
                  onTap: () => _select(i),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 8,
                    children: [
                      if (widget.checked && i == _selected)
                        AppIcon(
                          AppIcons.check,
                          size: 16,
                          color: colors.onSelected,
                        ),
                      Flexible(
                        child: Text(
                          tab.label,
                          maxLines: 1,
                          style:
                              (i == _selected ? AppText.bold : AppText.medium)(
                                14,
                                line: 36,
                                color: i == _selected
                                    ? colors.onSelected
                                    : colors.textHint,
                              ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Minus, count, plus. Keeps its own count.
class QuantityStepper extends StatefulWidget {
  const QuantityStepper({
    super.key,
    this.initial = 1,
    this.min = 0,
    this.max,
    this.onChanged,
  });

  final int initial;
  final int min;
  final int? max;
  final ValueChanged<int>? onChanged;

  @override
  State<QuantityStepper> createState() => _QuantityStepperState();
}

class _QuantityStepperState extends State<QuantityStepper> {
  late int _count = widget.initial;

  void _add(int step) {
    final count = _count + step;
    if (count < widget.min || count > (widget.max ?? count)) return;
    setState(() => _count += step);
    widget.onChanged?.call(_count);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    Widget button(AppIcons icon, String label, Color color, int step) =>
        Tooltip(
          message: label,
          child: TapSurface(
            color: color,
            radius: 13,
            onTap: () => _add(step),
            child: SizedBox.square(
              dimension: 44,
              child: Center(child: AppIcon(icon, size: 22, color: colors.icon)),
            ),
          ),
        );
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        button(AppIcons.minus, 'إنقاص الكمية', colors.neutral, -1),
        SizedBox(
          width: 44,
          child: Text(
            '$_count',
            textAlign: TextAlign.center,
            style: AppText.bold(19, line: 44, color: colors.textPrimary),
          ),
        ),
        button(AppIcons.plus, 'زيادة الكمية', colors.brandSoft, 1),
      ],
    );
  }
}

/// Dashed rounded outline for "add" cards.
class DashedBorderPainter extends CustomPainter {
  const DashedBorderPainter({required this.color, required this.radius});

  final Color color;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final outline = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          (Offset.zero & size).deflate(.5),
          Radius.circular(radius),
        ),
      );
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..color = color;
    for (final metric in outline.computeMetrics()) {
      for (var at = 0.0; at < metric.length; at += 8) {
        canvas.drawPath(metric.extractPath(at, at + 4), paint);
      }
    }
  }

  @override
  bool shouldRepaint(DashedBorderPainter old) =>
      old.color != color || old.radius != radius;
}
