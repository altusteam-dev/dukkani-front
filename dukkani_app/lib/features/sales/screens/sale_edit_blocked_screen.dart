import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// تعذر تعديل الفاتورة (03.14).
class SaleEditBlockedScreen extends StatelessWidget {
  const SaleEditBlockedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sale = context.shop.sale;
    final linked = shop.returnsOfSale(sale).toList();
    void show(GoodsReturn item) {
      shop.open(item);
      context.go('/returns/details');
    }

    return AppPage(
      title: 'تعذر تعديل الفاتورة',
      action: AppButton(
        'عرض العمليات المرتبطة',
        enabled: linked.isNotEmpty,
        onTap: () => show(linked.first),
      ),
      children: [
        SummaryCard(
          SummaryData(
            'الفاتورة #${sale.number}',
            linked.isEmpty ? 'لا توجد روابط' : 'توجد روابط',
            linked.isEmpty
                ? 'يمكن تعديل الفاتورة الآن'
                : 'مرتجعات أو تسديدات لاحقة',
          ),
          tone: linked.isEmpty ? Tone.neutral : Tone.caution,
        ),
        const Gap(12),
        for (final item in linked) ...[
          ListRow(
            RowData(item.kind.label, value: '#${item.number}'),
            height: 54,
            onTap: () => show(item),
          ),
          const Gap(10),
        ],
        const InfoNote(
          'عالج العمليات المرتبطة أولاً. لم تتغير بيانات الفاتورة.',
          minHeight: 66,
        ),
      ],
    );
  }
}
