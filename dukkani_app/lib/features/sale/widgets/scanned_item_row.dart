import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// One scanned product with its quantity buttons.
class ScannedItemRow extends StatelessWidget {
  const ScannedItemRow({
    super.key,
    required this.line,
    required this.onQuantity,
    this.highlighted = false,
    this.onTap,
  });

  final Line line;
  final ValueChanged<num> onQuantity;

  /// Marks the latest scanned product.
  final bool highlighted;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final quantity = line.quantity;
    return Material(
      color: colors.card,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: highlighted
            ? BorderSide(color: colors.brand, width: 1.5)
            : BorderSide.none,
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsetsDirectional.only(
            start: 14,
            end: 6,
            top: 7,
            bottom: 7,
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      line.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppText.bold(
                        15,
                        line: 25,
                        color: colors.textPrimary,
                      ),
                    ),
                    Text(
                      '${pounds(line.price)} / ${line.unit}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppText.regular(
                        12,
                        line: 21,
                        color: colors.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 11),
              _QuantityButton(
                label: 'إنقاص الكمية',
                icon: AppIcons.minus,
                color: colors.iconTile,
                iconColor: colors.icon,
                onTap: quantity > 1 ? () => onQuantity(quantity - 1) : null,
              ),
              SizedBox(
                width: 44,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    money(quantity),
                    style: AppText.bold(
                      19,
                      line: 32,
                      color: colors.textPrimary,
                    ),
                  ),
                ),
              ),
              _QuantityButton(
                label: 'زيادة الكمية',
                icon: AppIcons.plus,
                color: colors.brandSoft,
                iconColor: colors.onSelected,
                onTap: () => onQuantity(quantity + 1),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuantityButton extends StatelessWidget {
  const _QuantityButton({
    required this.label,
    required this.icon,
    required this.color,
    required this.iconColor,
    required this.onTap,
  });

  final String label;
  final AppIcons icon;
  final Color color;
  final Color iconColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    label: label,
    child: TapSurface(
      color: color,
      radius: 10,
      onTap: onTap,
      child: SizedBox.square(
        dimension: 44,
        child: Center(child: AppIcon(icon, size: 22, color: iconColor)),
      ),
    ),
  );
}
