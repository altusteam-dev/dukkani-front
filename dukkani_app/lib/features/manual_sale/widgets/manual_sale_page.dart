import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import 'product_picker.dart';
import '../../../data/shop.dart';
import '../../sale/sale_sheets.dart';

/// Manual invoice. Works on the sale being made, like the scanner.
class ManualSalePage extends StatelessWidget {
  const ManualSalePage({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final draft = context.shop.draft.value;
    final items = draft.lines.length;
    // Leaves the room to the products while typing.
    final typing = MediaQuery.viewInsetsOf(context).bottom > 0;
    return AppScaffold(
      bottom: typing ? null : _Summary(draft),
      body: Column(
        children: [
          const ScreenHeader(
            'فاتورة جديدة',
            size: 26,
            trailing: AppIconButton(
              AppIcons.more,
              label: 'خيارات الفاتورة',
              to: '/sale/options',
            ),
          ),
          Expanded(
            child: ProductPicker(
              countOf: (product) => draft.quantityOf(product.id),
              onCount: (product, count) =>
                  shop.draft.value = shop.draft.value.put(product, count),
              onEdit: (product) => editDraftLine(
                context,
                draft.lines.firstWhere((l) => l.productId == product.id),
              ),
              trailing: TapSurface(
                color: colors.card,
                radius: 10,
                onTap: items == 0 ? null : () => context.go('/sale/review'),
                child: SizedBox(
                  width: 112,
                  child: Text(
                    'المضافة ($items)',
                    textAlign: TextAlign.center,
                    style: AppText.bold(
                      12,
                      line: 32,
                      color: items == 0 ? colors.textMuted : colors.textPrimary,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Summary extends StatelessWidget {
  const _Summary(this.draft);

  final SaleDraft draft;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final enabled = !draft.isEmpty;
    final foreground = enabled ? colors.onBrand : colors.textMuted;
    return Container(
      padding: EdgeInsets.fromLTRB(
        AppLayout.pageMargin,
        8,
        AppLayout.pageMargin,
        10 + MediaQuery.viewPaddingOf(context).bottom,
      ),
      decoration: BoxDecoration(
        color: colors.card,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'إجمالي الفاتورة',
                      style: AppText.regular(
                        13,
                        line: 26,
                        color: colors.textMuted,
                      ),
                    ),
                    Text(
                      draft.isEmpty ? 'لا توجد منتجات بعد' : draft.countLabel,
                      style: AppText.regular(
                        12,
                        line: 21,
                        color: colors.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
              Text.rich(
                TextSpan(
                  text: money(draft.subtotal),
                  style: AppText.bold(29, line: 51, color: colors.textPrimary),
                  children: [
                    TextSpan(
                      text: '  ل.س',
                      style: AppText.regular(
                        14,
                        line: 35,
                        color: colors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const Gap(6),
          TapSurface(
            color: enabled ? colors.brand : colors.neutral,
            radius: 16,
            onTap: enabled ? () => context.go('/sale/review') : null,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  const SizedBox(width: 20),
                  Expanded(
                    child: Text(
                      'متابعة البيع',
                      textAlign: TextAlign.center,
                      style: AppText.bold(17, line: 52, color: foreground),
                    ),
                  ),
                  AppIcon(AppIcons.chevronLeft, size: 20, color: foreground),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
