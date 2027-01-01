import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';
import 'scanned_item_row.dart';

/// Invoice sheet under the camera: the latest product, or all of them.
class ScanSheet extends StatefulWidget {
  const ScanSheet({
    super.key,
    required this.draft,
    required this.expanded,
    required this.onExpanded,
    required this.onQuantity,
    required this.onItemTap,
    required this.onContinue,
  });

  final SaleDraft draft;
  final bool expanded;
  final ValueChanged<bool> onExpanded;
  final void Function(Line line, num quantity) onQuantity;
  final ValueChanged<Line> onItemTap;
  final VoidCallback onContinue;

  @override
  State<ScanSheet> createState() => _ScanSheetState();
}

class _ScanSheetState extends State<ScanSheet> {
  static const _margin = EdgeInsets.symmetric(horizontal: AppLayout.pageMargin);

  /// How far the finger moved the sheet; down is positive.
  double _dragged = 0;

  /// Whether the list was at its top when the finger landed.
  bool _fromTop = false;

  void _drag(double distance) => _dragged += distance;

  /// Opens or closes after a short pull, however slow it was.
  void _drop() {
    if (_dragged.abs() > 24) widget.onExpanded(_dragged < 0);
    _dragged = 0;
  }

  Widget _draggable(Widget child) => GestureDetector(
    behavior: HitTestBehavior.opaque,
    onVerticalDragStart: (_) => _dragged = 0,
    onVerticalDragUpdate: (details) => _drag(details.delta.dy),
    onVerticalDragEnd: (_) => _drop(),
    child: child,
  );

  /// Pulling the list down when it is at its top closes the sheet.
  bool _onListScroll(ScrollNotification scroll) {
    switch (scroll) {
      case ScrollStartNotification():
        _dragged = 0;
        _fromTop = scroll.metrics.extentBefore == 0;
      case OverscrollNotification(:final dragDetails?)
          when _fromTop && scroll.metrics.extentBefore == 0:
        _drag(dragDetails.delta.dy);
      case ScrollEndNotification():
        if (_dragged > 24) _drop();
        _dragged = 0;
      default:
    }
    return true;
  }

  /// The latest one first.
  List<Line> get _lines => widget.draft.lines.reversed.toList();

  Widget _row(int index) {
    final line = _lines[index];
    return ScannedItemRow(
      key: ValueKey(line.productId),
      line: line,
      highlighted: index == 0,
      onQuantity: (quantity) => widget.onQuantity(line, quantity),
      onTap: () => widget.onItemTap(line),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final bottomInset = MediaQuery.viewPaddingOf(context).bottom;
    return Material(
      color: colors.page,
      clipBehavior: Clip.antiAlias,
      borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _draggable(_header(colors)),
          if (widget.expanded)
            Flexible(
              child: NotificationListener<ScrollNotification>(
                onNotification: _onListScroll,
                child: ListView.separated(
                  shrinkWrap: true,
                  physics: const ClampingScrollPhysics(
                    parent: AlwaysScrollableScrollPhysics(),
                  ),
                  padding: _margin,
                  itemCount: _lines.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 8),
                  itemBuilder: (_, index) => _row(index),
                ),
              ),
            )
          else
            _draggable(Padding(padding: _margin, child: _row(0))),
          SizedBox(height: widget.expanded ? 12 : 3),
          Padding(
            padding: _margin,
            child: Divider(height: 1, thickness: 1, color: colors.border),
          ),
          Padding(padding: _margin, child: _total(colors)),
          Padding(
            padding: EdgeInsets.fromLTRB(
              AppLayout.pageMargin,
              4,
              AppLayout.pageMargin,
              bottomInset + 10,
            ),
            child: _continueButton(colors),
          ),
        ],
      ),
    );
  }

  Widget _header(AppColors colors) => Stack(
    children: [
      Padding(
        padding: const EdgeInsets.fromLTRB(24, 15, 24, 5),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.expanded ? 'المنتجات الممسوحة' : 'آخر منتج',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppText.black(
                      18,
                      line: 24,
                      color: colors.textPrimary,
                    ),
                  ),
                  Text(
                    '${widget.draft.piecesLabel} · ${widget.draft.kindsLabel}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppText.regular(
                      12,
                      line: 17,
                      color: colors.textMuted,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 9),
            Padding(
              padding: const EdgeInsets.only(top: 1),
              child: TapSurface(
                color: colors.iconTile,
                radius: 12,
                onTap: () => widget.onExpanded(!widget.expanded),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    minWidth: 112,
                    minHeight: 44,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        width: 81,
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            widget.expanded ? 'تصغير' : 'عرض الكل',
                            style: AppText.regular(
                              13,
                              line: 22,
                              color: colors.textPrimary,
                            ),
                          ),
                        ),
                      ),
                      Transform.flip(
                        flipY: !widget.expanded,
                        child: AppIcon(
                          AppIcons.down,
                          size: 20,
                          color: colors.icon,
                        ),
                      ),
                      const SizedBox(width: 11),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      PositionedDirectional(
        top: 10,
        start: 0,
        end: 0,
        child: Center(
          child: Container(
            width: 42,
            height: 4,
            decoration: BoxDecoration(
              color: colors.sheetHandle,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ),
      ),
    ],
  );

  Widget _total(AppColors colors) => Row(
    children: [
      Expanded(
        child: Text(
          'إجمالي الفاتورة',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppText.bold(14, line: 38, color: colors.textMuted),
        ),
      ),
      Padding(
        padding: const EdgeInsets.only(top: 4),
        child: Text(
          'ل.س',
          style: AppText.regular(14, line: 30, color: colors.textPrimary),
        ),
      ),
      ConstrainedBox(
        constraints: const BoxConstraints(minWidth: 81),
        child: Text(
          money(widget.draft.subtotal),
          textAlign: TextAlign.end,
          style: AppText.bold(28, line: 37, color: colors.textPrimary),
        ),
      ),
    ],
  );

  Widget _continueButton(AppColors colors) => TapSurface(
    color: colors.brand,
    radius: 16,
    onTap: widget.onContinue,
    child: SizedBox(
      height: 52,
      child: Row(
        children: [
          const SizedBox(width: 54),
          Expanded(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                'متابعة البيع',
                style: AppText.bold(17, line: 28, color: colors.onBrand),
              ),
            ),
          ),
          const SizedBox(width: 18),
          Transform.flip(
            flipX: true,
            child: AppIcon(AppIcons.back, size: 20, color: colors.onBrand),
          ),
          const SizedBox(width: 16),
        ],
      ),
    ),
  );
}
