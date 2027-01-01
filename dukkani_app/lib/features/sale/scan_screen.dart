import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/widgets/kit.dart';
import '../../data/shop.dart';
import 'sale_sheets.dart';
import 'widgets/camera_backdrop.dart';
import 'widgets/scan_colors.dart';
import 'widgets/scan_header.dart';
import 'widgets/scan_sheet.dart';
import 'widgets/viewfinder.dart';
import '../../core/remembered.dart';

/// 02.01 and 02.02 | مسح الباركود
///
/// The drawn camera stands in for the real one: it reads a product by itself
/// at first, then one at each tap on the frame.
class ScanScreen extends StatefulWidget {
  const ScanScreen({super.key});

  @override
  State<ScanScreen> createState() => _ScanScreenState();
}

class _ScanScreenState extends State<ScanScreen> {
  bool _expanded = false;
  bool _showAdded = false;
  Timer? _reading;
  Timer? _toast;

  /// Scanned products, the latest one last, for taking back.
  final List<Product> _scanned = [];

  @override
  void initState() {
    super.initState();
    if (shop.draft.value.isEmpty) {
      _reading = Timer(const Duration(milliseconds: 1400), () {
        if (ModalRoute.of(context)?.isCurrent ?? false) _scan();
      });
    }
  }

  @override
  void dispose() {
    _reading?.cancel();
    _toast?.cancel();
    super.dispose();
  }

  void _scan() {
    _reading?.cancel();
    final product = shop.readBarcode();
    if (recall('scan.vibrate', true)) HapticFeedback.lightImpact();
    if (recall('scan.sound', true)) SystemSound.play(SystemSoundType.click);
    _scanned.add(product);
    shop.draft.value = shop.draft.value.scan(product);
    setState(() => _showAdded = true);
    _toast?.cancel();
    _toast = Timer(const Duration(milliseconds: 1800), () {
      setState(() => _showAdded = false);
    });
  }

  void _undo() {
    final draft = shop.draft.value;
    if (draft.isEmpty) return;
    final last = _scanned.isEmpty
        ? shop.productById(draft.lines.last.productId)
        : _scanned.removeLast();
    setState(() => _showAdded = false);
    if (last == null) return;
    shop.draft.value = draft.put(last, draft.quantityOf(last.id) - 1);
  }

  @override
  Widget build(BuildContext context) {
    final draft = context.shop.draft.value;
    final expanded = _expanded && !draft.isEmpty;
    return CameraScaffold(
      // Short screens scroll instead of squeezing the camera frame.
      minHeight: 640,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 8, 24, 0),
            child: ScanHeader(
              title: 'مسح الباركود',
              titleSize: 19,
              onBack: context.back,
            ),
          ),
          Expanded(flex: 214, child: expanded ? _paused() : _camera()),
          Flexible(
            flex: expanded ? 581 : 0,
            child: AnimatedSize(
              duration: const Duration(milliseconds: 260),
              curve: Curves.easeOutCubic,
              alignment: Alignment.topCenter,
              child: draft.isEmpty
                  ? SizedBox(
                      width: double.infinity,
                      height: MediaQuery.viewPaddingOf(context).bottom,
                    )
                  : ScanSheet(
                      draft: draft,
                      expanded: expanded,
                      onExpanded: (value) => setState(() => _expanded = value),
                      onQuantity: (line, quantity) =>
                          shop.draft.value = draft.edit(
                            line.productId,
                            line.copyWith(quantity: quantity),
                          ),
                      onItemTap: (line) => editDraftLine(context, line),
                      onContinue: () => context.go('/sale/review'),
                    ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _paused() => Align(
    alignment: const Alignment(0, -.03),
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 44, vertical: 7),
      decoration: BoxDecoration(
        color: ScanColors.control,
        borderRadius: BorderRadius.circular(17),
      ),
      child: Text(
        'المسح متوقف مؤقتاً',
        style: AppText.bold(13, line: 22, color: ScanColors.onControl),
      ),
    ),
  );

  Widget _camera() => Column(
    children: [
      Expanded(
        child: Align(
          alignment: const Alignment(0, .35),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: _scan,
                  child: const Viewfinder(),
                ),
                const SizedBox(height: 12),
                Text(
                  'وجّه الكاميرا نحو الباركود',
                  style: AppText.regular(
                    14,
                    line: 32,
                    color: ScanColors.onControl,
                  ),
                ),
                const SizedBox(height: 18),
                AnimatedOpacity(
                  opacity: _showAdded ? 1 : 0,
                  duration: const Duration(milliseconds: 220),
                  child: ExcludeSemantics(
                    excluding: !_showAdded,
                    child: _addedToast(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      Padding(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: TapSurface(
                color: ScanColors.control,
                radius: 13,
                onTap: _undo,
                child: Padding(
                  padding: const EdgeInsetsDirectional.only(start: 12, end: 20),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    spacing: 14,
                    children: [
                      const AppIcon(
                        AppIcons.undo,
                        size: 18,
                        color: ScanColors.onControl,
                      ),
                      Flexible(
                        child: Text(
                          'تراجع عن آخر مسح',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppText.bold(
                            12,
                            line: 44,
                            color: ScanColors.onControl,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Tooltip(
              message: 'إدخال الباركود يدوياً',
              child: TapSurface(
                color: ScanColors.control,
                radius: 14,
                onTap: () => context.go('/sale/enter-barcode'),
                child: const SizedBox.square(
                  dimension: 44,
                  child: Center(
                    child: AppIcon(
                      AppIcons.keyboard,
                      size: 22,
                      color: ScanColors.onControl,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ],
  );

  Widget _addedToast() => Container(
    padding: const EdgeInsetsDirectional.only(start: 13, end: 27),
    decoration: BoxDecoration(
      color: ScanColors.toast,
      borderRadius: BorderRadius.circular(17),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 25,
      children: [
        const AppIcon(AppIcons.check, size: 16, color: ScanColors.onToast),
        Text(
          'تمت إضافة المنتج',
          style: AppText.bold(12, line: 34, color: ScanColors.onToast),
        ),
      ],
    ),
  );
}

/// Full-screen camera with content on top.
class CameraScaffold extends StatelessWidget {
  const CameraScaffold({
    super.key,
    required this.child,
    this.minHeight = 0,
    this.statusBarColor,
  });

  final Widget child;
  final double minHeight;

  /// Fills the strip behind the status bar; the camera shows when null.
  final Color? statusBarColor;

  @override
  Widget build(BuildContext context) {
    final statusBar = statusBarColor;
    final lightBar = statusBar != null && statusBar.computeLuminance() > .5;
    final top = MediaQuery.viewPaddingOf(context).top;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: lightBar ? Brightness.dark : Brightness.light,
        statusBarBrightness: lightBar ? Brightness.light : Brightness.dark,
        systemNavigationBarColor: Colors.transparent,
      ),
      child: Scaffold(
        backgroundColor: ScanColors.control,
        resizeToAvoidBottomInset: false,
        body: Stack(
          fit: StackFit.expand,
          children: [
            const CameraBackdrop(),
            if (statusBar != null)
              Align(
                alignment: Alignment.topCenter,
                child: Container(height: top, color: statusBar),
              ),
            Padding(
              padding: EdgeInsets.only(top: top),
              child: LayoutBuilder(
                builder: (context, constraints) => SingleChildScrollView(
                  child: Center(
                    child: SizedBox(
                      height: math.max(constraints.maxHeight, minHeight),
                      width: math.min(
                        constraints.maxWidth,
                        AppLayout.maxContentWidth,
                      ),
                      child: child,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
