import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// Condition the product came back in.
enum ReturnCondition { usable, damaged }

/// Chosen product with its quantity and condition.
class ReturnItemCard extends StatelessWidget {
  const ReturnItemCard({
    super.key,
    required this.line,
    required this.detail,
    required this.quantityLabel,
    required this.available,
    required this.onChanged,
    this.damagedLabel,
    this.note,
    this.checkbox = false,
  });

  /// The product, with the quantity that comes back.
  final Line line;
  final String detail;
  final String quantityLabel;

  /// Most that can be returned.
  final num available;

  /// Gets a quantity of zero when the product is left out.
  final ValueChanged<Line> onChanged;

  /// Shows the condition choice when given.
  final String? damagedLabel;

  /// Text under the quantity when there is no condition to pick.
  final String? note;
  final bool checkbox;

  ReturnCondition get _condition =>
      line.damaged ? ReturnCondition.damaged : ReturnCondition.usable;

  void _setCondition(ReturnCondition condition) =>
      onChanged(line.copyWith(damaged: condition == ReturnCondition.damaged));

  /// Opens what each condition means, and where a refused one is explained.
  Future<void> _explain(BuildContext context) async {
    final condition = await Navigator.of(context)
        .pushNamed<Object?>('/returns/condition', arguments: _condition);
    if (condition is ReturnCondition) _setCondition(condition);
  }

  Widget _option(
    BuildContext context,
    ReturnCondition condition,
    String label,
    double height,
  ) {
    final colors = context.colors;
    final selected = condition == _condition;
    final tone = condition == ReturnCondition.usable
        ? colors.positive
        : colors.critical;
    return Semantics(
      selected: selected,
      child: TapSurface(
        color: selected ? tone.background : colors.page,
        radius: 14,
        onTap: () => _setCondition(condition),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: AppText.medium(
              15,
              line: height,
              color: selected ? tone.text : colors.textPrimary,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final damagedLabel = this.damagedLabel;
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 6, 12, 10),
      decoration: BoxDecoration(
        color: colors.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colors.brand, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            spacing: 12,
            children: [
              if (checkbox)
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => onChanged(line.copyWith(quantity: 0)),
                  child: IconTile(
                    AppIcons.check,
                    size: 26,
                    radius: 7,
                    color: colors.brand,
                    iconColor: colors.onBrand,
                  ),
                ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      line.name,
                      style: AppText.medium(
                        17,
                        line: 27,
                        color: colors.textPrimary,
                      ),
                    ),
                    Text(
                      detail,
                      style: AppText.regular(
                        13,
                        line: 26,
                        color: colors.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const Gap(8),
          Row(
            children: [
              Expanded(
                child: Text(
                  quantityLabel,
                  style: (checkbox ? AppText.regular : AppText.medium)(
                    checkbox ? 12 : 14,
                    line: 22,
                    color: colors.textPrimary,
                  ),
                ),
              ),
              QuantityStepper(
                // Starts again when the quantity is set from outside.
                key: ValueKey((line.productId, line.quantity)),
                initial: line.quantity.round(),
                max: available.round(),
                onChanged: (count) => onChanged(line.copyWith(quantity: count)),
              ),
            ],
          ),
          if (note != null) ...[
            const Gap(8),
            BodyText(note!, size: 12, line: 42),
          ],
          if (damagedLabel != null) ...[
            Gap(checkbox ? 9 : 12),
            if (checkbox)
              Row(
                spacing: 8,
                children: [
                  const Expanded(
                    child: FieldLabel('حالة المنتج', size: 13, line: 36),
                  ),
                  SizedBox(
                    width: 80,
                    child: _option(context, ReturnCondition.usable, 'سليم', 36),
                  ),
                  SizedBox(
                    width: 80,
                    child: _option(
                      context,
                      ReturnCondition.damaged,
                      damagedLabel,
                      36,
                    ),
                  ),
                ],
              )
            else ...[
              Halves(
                _option(context, ReturnCondition.usable, 'سليم', 38),
                _option(context, ReturnCondition.damaged, damagedLabel, 38),
                gap: 10,
              ),
              const Gap(6),
              ListRow(
                const RowData('تفاصيل حالة المنتج'),
                height: 40,
                compact: true,
                onTap: () => _explain(context),
              ),
            ],
          ],
        ],
      ),
    );
  }
}
