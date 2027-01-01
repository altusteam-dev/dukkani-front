import 'dart:ui' show lerpDouble;

import 'package:flutter/physics.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_layout.dart';
import 'app_icon.dart';

/// Main tabs, in reading order (the first one sits on the right).
enum AppTab {
  home('الرئيسية', AppIcons.navHome),
  products('المنتجات', AppIcons.navProducts),
  invoices('الفواتير', AppIcons.navInvoices),
  debts('الديون', AppIcons.navDebts),
  more('المزيد', AppIcons.navMore);

  const AppTab(this.label, this.icon);

  final String label;
  final AppIcons icon;
}

/// Floating bottom navigation bar. The highlight can be dragged between the
/// tabs; it opens the one it is dropped on.
class AppBottomNav extends StatefulWidget {
  const AppBottomNav({super.key, required this.current, this.onSelected});

  final AppTab current;
  final ValueChanged<AppTab>? onSelected;

  static const height = 56.0;
  static const _gapAboveSystemBar = 6.0;
  static const _minBottomGap = 16.0;

  /// Distance from the bottom of the screen to the bottom of the bar.
  static double bottomGap(BuildContext context) {
    final inset = MediaQuery.viewPaddingOf(context).bottom + _gapAboveSystemBar;
    return inset < _minBottomGap ? _minBottomGap : inset;
  }

  @override
  State<AppBottomNav> createState() => _AppBottomNavState();
}

class _AppBottomNavState extends State<AppBottomNav>
    with TickerProviderStateMixin {
  static const _tabs = AppTab.values;
  static const _padding = EdgeInsets.fromLTRB(9, 4, 7, 4);
  static const _gap = 4.0;

  /// Every tab screen has its own bar. The bar of the opened tab takes the
  /// highlight over from where the last one left it.
  static double? _handover;

  /// Tab under the highlight, with fractions while it moves.
  late final _position = AnimationController.unbounded(
    vsync: this,
    value: _handover ?? widget.current.index.toDouble(),
  );

  /// 0 at rest, 1 while held.
  late final _lift = AnimationController(
    vsync: this,
    value: _handover == null ? 0 : .6,
    duration: const Duration(milliseconds: 180),
  );

  /// Tab the finger is on.
  int _hovered = 0;

  @override
  void initState() {
    super.initState();
    if (_handover != null) _settle(widget.current.index);
    _handover = null;
  }

  @override
  void didUpdateWidget(AppBottomNav old) {
    super.didUpdateWidget(old);
    if (old.current != widget.current) _settle(widget.current.index);
  }

  @override
  void dispose() {
    _position.dispose();
    _lift.dispose();
    super.dispose();
  }

  void _settle(int index) {
    final spring = SpringDescription.withDampingRatio(
      mass: 1,
      stiffness: 420,
      ratio: .78,
    );
    _position.animateWith(
      SpringSimulation(
        spring,
        _position.value,
        index.toDouble(),
        0,
        snapToEnd: true,
      ),
    );
    _lift.reverse();
  }

  void _select(int index) {
    final tab = _tabs[index];
    if (tab == widget.current) {
      widget.onSelected?.call(tab);
      return _settle(index);
    }
    _handover = _position.value;
    widget.onSelected?.call(tab);
    // The new screen covers this bar, which goes back to its own tab.
    _settle(widget.current.index);
    WidgetsBinding.instance.addPostFrameCallback((_) => _handover = null);
  }

  void _follow(Offset point, double width) {
    final step = _step(width);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final fromStart = isRtl
        ? width - _padding.right - point.dx
        : point.dx - _padding.left;
    final position = ((fromStart - (step - _gap) / 2) / step).clamp(
      0.0,
      _tabs.length - 1.0,
    );
    _position.value = position;
    final hovered = position.round();
    if (hovered == _hovered) return;
    _hovered = hovered;
    HapticFeedback.selectionClick();
  }

  /// Distance between the centres of two tabs.
  double _step(double width) =>
      (width - _padding.horizontal + _gap) / _tabs.length;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppLayout.pageMargin,
        0,
        AppLayout.pageMargin,
        AppBottomNav.bottomGap(context),
      ),
      child: Center(
        heightFactor: 1,
        child: Container(
          height: AppBottomNav.height,
          constraints: const BoxConstraints(maxWidth: 480),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppBottomNav.height / 2),
            boxShadow: const [
              BoxShadow(
                color: Color(0x17292C30),
                offset: Offset(0, 5),
                blurRadius: 16,
                spreadRadius: -1,
              ),
              BoxShadow(
                color: Color(0x0D292C30),
                offset: Offset(0, 1),
                blurRadius: 4,
              ),
            ],
          ),
          child: Material(
            color: colors.card,
            clipBehavior: Clip.antiAlias,
            shape: StadiumBorder(side: BorderSide(color: colors.navBorder)),
            child: LayoutBuilder(
              builder: (context, constraints) => _bar(constraints.maxWidth),
            ),
          ),
        ),
      ),
    );
  }

  Widget _bar(double width) => GestureDetector(
    behavior: HitTestBehavior.opaque,
    onHorizontalDragStart: (details) {
      _hovered = widget.current.index;
      _lift.forward();
      _follow(details.localPosition, width);
    },
    onHorizontalDragUpdate: (details) => _follow(details.localPosition, width),
    onHorizontalDragCancel: () => _settle(widget.current.index),
    onHorizontalDragEnd: (_) => _select(_hovered),
    child: AnimatedBuilder(
      animation: Listenable.merge([_position, _lift]),
      builder: (context, _) {
        final step = _step(width);
        final lift = Curves.easeOut.transform(_lift.value);
        final size = Size(
          lerpDouble(34, step - _gap + 6, lift)!,
          lerpDouble(34, 46, lift)!,
        );
        return Stack(
          children: [
            PositionedDirectional(
              start:
                  (Directionality.of(context) == TextDirection.rtl
                      ? _padding.right
                      : _padding.left) +
                  (step - _gap) / 2 +
                  _position.value * step -
                  size.width / 2,
              top: (AppBottomNav.height - size.height) / 2,
              width: size.width,
              height: size.height,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: context.colors.brand,
                  borderRadius: BorderRadius.circular(size.height / 2),
                ),
              ),
            ),
            Padding(
              padding: _padding,
              child: Row(
                spacing: _gap,
                children: [
                  for (final tab in _tabs)
                    Expanded(
                      child: _NavItem(
                        tab: tab,
                        active: tab == widget.current,
                        highlight: (1 - (_position.value - tab.index).abs())
                            .clamp(0, 1),
                        lift: lift,
                        onTap: () => _select(tab.index),
                      ),
                    ),
                ],
              ),
            ),
          ],
        );
      },
    ),
  );
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.tab,
    required this.active,
    required this.highlight,
    required this.lift,
    required this.onTap,
  });

  final AppTab tab;
  final bool active;

  /// How much of the highlight is behind the icon, from 0 to 1.
  final double highlight;
  final double lift;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Semantics(
      container: true,
      button: true,
      selected: active,
      label: tab.label,
      child: InkResponse(
        onTap: onTap,
        radius: 20,
        child: Center(
          child: Transform.scale(
            scale: 1 + .14 * highlight * lift,
            child: AppIcon(
              tab.icon,
              size: 24,
              color: Color.lerp(colors.icon, colors.onBrand, highlight)!,
            ),
          ),
        ),
      ),
    );
  }
}
