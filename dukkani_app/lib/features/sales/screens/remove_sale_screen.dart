import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// إزالة الفاتورة من السجل (03.10).
class RemoveSaleScreen extends StatefulWidget {
  const RemoveSaleScreen({super.key});

  @override
  State<RemoveSaleScreen> createState() => _RemoveSaleScreenState();
}

class _RemoveSaleScreenState extends State<RemoveSaleScreen> {
  /// Kept, because another sale is the open one once it is gone.
  final Sale _sale = shop.sale;

  @override
  Widget build(BuildContext context) => AppPage(
    title: 'إزالة الفاتورة من السجل',
    action: AppButton.danger(
      'تأكيد الإزالة',
      onTap: () {
        if (shop.returnsOfSale(_sale).isNotEmpty) {
          return context.go('/sales/edit-blocked');
        }
        shop.removeSale(_sale);
        showNote(context, 'أزيلت الفاتورة #${_sale.number}');
        context.go('/sales');
      },
    ),
    children: [
      ListRow(
        RowData('الفاتورة المحددة', value: '#${_sale.number}'),
        height: 54,
      ),
      const Gap(10),
      const InfoNote(
        'تزال من العرض المعتاد بعد معالجة روابطها، ويبقى أصلها وأثرها في سجل التدقيق.',
        tone: Tone.critical,
        minHeight: 66,
      ),
    ],
  );
}
