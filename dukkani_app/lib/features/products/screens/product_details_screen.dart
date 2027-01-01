import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';
import '../data/category_store.dart';

/// تفاصيل المنتج (04.13).
class ProductDetailsScreen extends StatelessWidget {
  const ProductDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final product = context.shop.product;
    return AppPage(
      title: 'تفاصيل المنتج',
      trailing: AppIconButton(
        AppIcons.more,
        label: 'خيارات المنتج',
        onTap: () => context.go('/products/options'),
      ),
      action: const AppButton.neutral(
        'مسح منتج آخر',
        icon: AppIcons.scan,
        height: 52,
        to: '/sale/lookup',
      ),
      gap: 20,
      children: [
        _Identity(product),
        Gap(16),
        FigureCard(
          icon: AppIcons.box,
          label: 'الكمية المتوفرة',
          value: signed(product.stock, plus: false),
          unit: product.unit,
          caption: 'الحد الأدنى: ${amountOf(product.minimum, product.unit)}',
          to: '/stock/adjust',
        ),
        Gap(16),
        Halves(
          _PriceCard('سعر البيع', pounds(product.price), to: '/stock/price'),
          _PriceCard('آخر تكلفة شراء', pounds(product.cost)),
          gap: 12,
        ),
        Gap(12),
        Halves(
          CompactButton(
            'تزويد المخزون',
            wide: true,
            balanced: true,
            icon: AppIcons.plus,
            height: 48,
            bold: true,
            to: '/stock/supply',
          ),
          CompactButton(
            'تعديل المنتج',
            wide: true,
            balanced: true,
            icon: AppIcons.edit,
            kind: AppButtonKind.card,
            height: 48,
            bold: true,
            to: '/products/edit',
          ),
          gap: 12,
        ),
        Gap(14),
        SectionTitle('بيانات المنتج', size: 20, line: 40),
        Gap(4),
        DetailsCard([
          RowData('وحدة القياس', value: product.unit),
          RowData('الربح التقديري', value: pounds(product.profit)),
          RowData(
            'الباركود',
            value: product.barcode.isEmpty ? '—' : product.barcode,
          ),
          for (final pack in product.packs)
            RowData(
              '${pack.name} · ${amountOf(pack.units, product.unit)}',
              value: pounds(pack.price),
            ),
        ], height: 48),
        Gap(16),
        _HistoryLink(),
      ],
    );
  }
}

class _Identity extends StatelessWidget {
  const _Identity(this.product);

  final Product product;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    Widget detail(String text, double size) => Text(
      text,
      style: AppText.regular(size, line: 22, color: colors.textMuted),
    );
    return Container(
      padding: const EdgeInsetsDirectional.fromSTEB(16, 10, 14, 10),
      decoration: BoxDecoration(
        color: colors.card,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        spacing: 14,
        children: [
          if (product.hasPhoto)
            Container(
              width: 64,
              height: 64,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: colors.neutral,
                borderRadius: BorderRadius.circular(15),
              ),
              child: const AppArtwork(AppArt.productSample, width: 44),
            )
          else
            const IconTile(AppIcons.box, size: 64, iconSize: 34, radius: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  style: AppText.black(20, line: 34, color: colors.textPrimary),
                ),
                detail(categoryStore.nameOf(product.categoryId), 13),
                if (product.barcode.isNotEmpty) detail(product.barcode, 12),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PriceCard extends StatelessWidget {
  const _PriceCard(this.label, this.value, {this.to});

  final String label;
  final String value;
  final String? to;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final path = to;
    return TapSurface(
      color: colors.card,
      radius: 16,
      onTap: path == null ? null : () => context.go(path),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: AppText.regular(13, line: 24, color: colors.textMuted),
            ),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                value,
                style: AppText.bold(25, line: 44, color: colors.textPrimary),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HistoryLink extends StatelessWidget {
  const _HistoryLink();

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return TapSurface(
      color: colors.card,
      radius: 14,
      onTap: () => context.go('/stock/movements'),
      child: Container(
        constraints: const BoxConstraints(minHeight: 48),
        padding: const EdgeInsetsDirectional.only(start: 14, end: 12),
        child: Row(
          spacing: 10,
          children: [
            AppIcon(AppIcons.history, size: 22, color: colors.icon),
            Expanded(
              child: Text(
                'سجل الحركات والأسعار',
                style: AppText.bold(14, line: 24, color: colors.textPrimary),
              ),
            ),
            AppIcon(AppIcons.chevronLeft, size: 20, color: colors.icon),
          ],
        ),
      ),
    );
  }
}
