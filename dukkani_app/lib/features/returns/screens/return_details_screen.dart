import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';
import '../return_correction.dart';

/// تفاصيل مرتجع (06.25).
class ReturnDetailsScreen extends StatelessWidget {
  const ReturnDetailsScreen({super.key});

  static String _stock(GoodsReturn item) {
    final usable = item.lines.where((line) => !line.damaged).pieces;
    if (usable == 0) return 'تالف، لم يعد للمخزون';
    return item.ofSale
        ? 'أعيدت ${amountOf(usable)}'
        : 'خُصمت ${amountOf(usable)}';
  }

  @override
  Widget build(BuildContext context) {
    final item = context.shop.goodsReturn;
    final replacement = item.replacement;
    final refund = item.refund ?? item.total;
    final original = openOriginal(context, item);
    return AppPage(
      title: 'تفاصيل المرتجع',
      titleSize: 26,
      trailing: const AppIconButton(
        AppIcons.more,
        label: 'خيارات',
        to: '/returns/options',
      ),
      action: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppButton.neutral(
            'تعديل المرتجع',
            height: 46,
            enabled: !item.cancelled,
            to: '/returns/edit',
          ),
          const Gap(15),
          AppButton(
            'عرض الفاتورة الأصلية',
            enabled: original != null,
            onTap: original,
          ),
        ],
      ),
      children: [
        SummaryCard(
          SummaryData(
            '#${item.number} · ${item.time.numeric}',
            pounds(item.total),
            item.source == null
                ? '${item.kind.label} · دون فاتورة'
                : '${item.kind.label} · الفاتورة #${item.source}',
          ),
          badge: item.cancelled ? 'ملغى' : 'معتمد',
          large: true,
        ),
        const Gap(14),
        const SectionTitle('المنتجات'),
        const Gap(8),
        RowList(
          [
            for (final line in item.lines)
              RowData(
                line.name,
                subtitle:
                    '${amountOf(line.quantity, line.unit)} × '
                    '${money(line.price)} · '
                    '${line.damaged ? 'تالف' : 'سليم'}',
                value: pounds(line.total),
              ),
            if (replacement != null)
              RowData(
                'البديل: ${replacement.name}',
                subtitle:
                    '${amountOf(replacement.quantity)} × '
                    '${money(replacement.price)}',
                value: pounds(replacement.total),
              ),
          ],
          height: 72,
          gap: 6,
          strong: true,
        ),
        const Gap(14),
        const SectionTitle('التسوية'),
        const Gap(6),
        DetailsCard([
          RowData('قيمة المرتجع', value: pounds(item.total)),
          RowData(
            refund < 0 ? 'المبلغ المقبوض' : 'المبلغ المسترد',
            value: pounds(refund.abs()),
          ),
          if (item.credit > 0)
            RowData('تخفيض الدين', value: pounds(item.credit)),
          RowData('وسيلة الرد', value: item.method),
          RowData('حالة المخزون', value: _stock(item)),
          if (item.reason case final reason?)
            RowData('قرار الإرجاع', value: reason),
        ]),
      ],
    );
  }
}
