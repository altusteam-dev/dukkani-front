import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// The units of the product being added or edited, or null when the screen
/// shows the units of the open product.
ValueNotifier<List<Pack>>? draftPacks(BuildContext context) =>
    switch (ModalRoute.of(context)?.settings.arguments) {
      final ValueNotifier<List<Pack>> packs => packs,
      (final ValueNotifier<List<Pack>> packs, _) => packs,
      _ => null,
    };

/// Keeps [packs] in the form that opened the screen, or in the product.
void savePacks(BuildContext context, List<Pack> packs) {
  final draft = draftPacks(context);
  draft != null
      ? draft.value = packs
      : shop.updateProduct(shop.product.copyWith(packs: packs));
}

/// وحدات التعبئة (90.91).
class PackagingScreen extends StatelessWidget {
  const PackagingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final product = context.shop.product;
    final draft = draftPacks(context);
    return ValueListenableBuilder(
      valueListenable: draft ?? ValueNotifier(product.packs),
      builder: (context, packs, _) => AppPage(
        title: 'وحدات التعبئة',
        action: AppButton(
          'إضافة وحدة',
          onTap: () =>
              context.go('/products/packaging/add', arguments: (draft, null)),
        ),
        children: [
          RowList([
            RowData('الوحدة الأساسية', value: product.unit),
          ], height: 54),
          const Gap(10),
          RowList(
            [
              if (draft == null)
                RowData(
                  product.unit,
                  subtitle: 'معامل التحويل: 1',
                  value: pounds(product.price),
                ),
              for (final pack in packs)
                RowData(
                  pack.name,
                  subtitle: amountOf(pack.units),
                  value: pounds(pack.price),
                  onTap: () => context.go(
                    '/products/packaging/edit',
                    arguments: (draft, pack),
                  ),
                ),
            ],
            height: 72,
            gap: 10,
          ),
          const Gap(10),
          InfoNote(
            'تحفظ معاملات التحويل المستخدمة في الفواتير السابقة.',
            minHeight: 66,
          ),
        ],
      ),
    );
  }
}
