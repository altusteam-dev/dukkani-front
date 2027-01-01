import 'dart:async';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/widgets/kit.dart';
import 'scan_screen.dart';
import 'widgets/scan_colors.dart';
import 'widgets/scan_header.dart';
import 'widgets/viewfinder.dart';
import '../../data/shop.dart';
import '../products/data/category_store.dart';

/// 02.05 | البحث بالباركود
///
/// Finds a product after a moment, or at a tap on the frame. Stands in for
/// the real camera.
class LookupScreen extends StatefulWidget {
  const LookupScreen({super.key, this.pick = false});

  /// Returns the barcode instead of opening the results.
  final bool pick;

  @override
  State<LookupScreen> createState() => _LookupScreenState();
}

class _LookupScreenState extends State<LookupScreen> {
  Timer? _reading;

  @override
  void initState() {
    super.initState();
    _wait();
  }

  @override
  void dispose() {
    _reading?.cancel();
    super.dispose();
  }

  void _wait() {
    _reading?.cancel();
    _reading = Timer(const Duration(milliseconds: 2600), () {
      if (ModalRoute.of(context)?.isCurrent ?? false) _read();
    });
  }

  void _read() {
    _reading?.cancel();
    HapticFeedback.lightImpact();
    final isNew = ModalRoute.of(context)?.settings.arguments == newBarcode;
    _found(isNew ? shop.newBarcode() : shop.readBarcode().barcode);
  }

  void _found(String barcode) => widget.pick
      ? Navigator.of(context).pop<Object?>(barcode)
      : context.go('/sale/search-results', arguments: barcode);

  Future<void> _enter() async {
    if (!widget.pick) return context.go('/sale/enter-barcode');
    final isNew = ModalRoute.of(context)?.settings.arguments == newBarcode;
    final typed = await Navigator.of(context).pushNamed<Object?>(
      '/sale/find-barcode/enter',
      arguments: isNew ? newBarcode : null,
    );
    if (!mounted) return;
    typed is String ? _found(typed) : _wait();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return CameraScaffold(
      statusBarColor: colors.page,
      minHeight: 400,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 8, 24, 0),
            child: ScanHeader(
              title: 'البحث بالباركود',
              titleSize: 17,
              onBack: context.back,
            ),
          ),
          Expanded(
            child: Align(
              alignment: const Alignment(0, -.057),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: _read,
                      child: const Viewfinder(),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'وجّه الكاميرا نحو باركود المنتج',
                      style: AppText.regular(
                        14,
                        line: 40,
                        color: ScanColors.onControl,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          ActionArea(
            child: TapSurface(
              color: colors.page,
              radius: 14,
              onTap: _enter,
              child: Padding(
                padding: const EdgeInsetsDirectional.only(start: 14, end: 34),
                child: Row(
                  children: [
                    AppIcon(AppIcons.keyboard, size: 20, color: colors.icon),
                    Expanded(
                      child: Text(
                        'إدخال الباركود يدوياً',
                        textAlign: TextAlign.center,
                        style: AppText.bold(
                          15,
                          line: 52,
                          color: colors.textPrimary,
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

/// 02.06 | نتائج البحث
class SearchResultsScreen extends StatefulWidget {
  const SearchResultsScreen({super.key});

  @override
  State<SearchResultsScreen> createState() => _SearchResultsScreenState();
}

class _SearchResultsScreenState extends State<SearchResultsScreen> with Inputs {
  @override
  Widget build(BuildContext context) {
    // Opens with the barcode that was read or typed.
    final asked = ModalRoute.of(context)?.settings.arguments;
    final query = input('query', asked is String ? asked : '').text;
    final products = context.shop.findProducts(query);
    return AppPage(
      title: 'نتائج البحث',
      children: [
        SearchField('ابحث عن منتج أو باركود', controller: input('query')),
        const Gap(12),
        if (products.isEmpty)
          const BodyText('لا توجد نتائج مطابقة', center: true, line: 48),
        RowList(height: 72, gap: 10, [
          for (final product in products)
            RowData(
              product.name,
              subtitle:
                  '${categoryStore.nameOf(product.categoryId)} · المخزون '
                  '${signed(product.stock, plus: false)}',
              value: pounds(product.price),
              onTap: () {
                shop.open(product);
                context.go('/products/details');
              },
            ),
        ]),
      ],
    );
  }
}
