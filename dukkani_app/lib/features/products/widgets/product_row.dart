import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// Product with its stock count. Opens the product.
class ProductRow extends StatelessWidget {
  const ProductRow(
    this.product, {
    super.key,
    this.detail,
    this.height = 70,
    this.tile = 46,
    this.detailSize = 13,
    this.arrow = true,
  });

  final Product product;

  /// The price of one unit when null.
  final String? detail;
  final double height;
  final double tile;
  final double detailSize;
  final bool arrow;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return TapSurface(
      color: colors.card,
      radius: 14,
      onTap: () {
        shop.open(product);
        context.go('/products/details');
      },
      child: Container(
        constraints: BoxConstraints(minHeight: height),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Row(
          children: [
            if (product.hasPhoto)
              Container(
                width: tile,
                height: tile,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: colors.neutral,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: AppArtwork(AppArt.productSample, width: tile * .7),
              )
            else
              IconTile(
                AppIcons.box,
                size: tile,
                iconSize: tile / 2 + 1,
                radius: 12,
              ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    style: AppText.bold(
                      15,
                      line: 27,
                      color: colors.textPrimary,
                    ),
                  ),
                  Text(
                    detail ?? '${pounds(product.price)} / ${product.unit}',
                    style: (detailSize > 12 ? AppText.medium : AppText.regular)(
                      detailSize,
                      line: detailSize > 12 ? 24 : 20,
                      color: colors.textMuted,
                    ),
                  ),
                ],
              ),
            ),
            if (arrow) ...[
              AppIcon(AppIcons.chevronLeft, size: 16, color: colors.textMuted),
              const SizedBox(width: 5),
            ] else
              const SizedBox(width: 8),
            StockBadge(signed(product.stock, plus: false), tone: product.tone),
          ],
        ),
      ),
    );
  }
}
