import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// الصندوق والأرصدة (09.07).
class CashScreen extends StatelessWidget {
  const CashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final shop = context.shop;
    return AppPage(
      title: 'الصندوق والأرصدة',
      children: [
        SummaryCard(
          SummaryData(
            'إجمالي الأرصدة بالمعادل',
            signed(shop.worth, plus: false, as: pounds),
            'سعر التقييم: ${rateText(shop.rate.value.value)} ل.س / \$1',
          ),
          icon: AppIcons.settings,
        ),
        const Gap(12),
        SectionTitle('الأرصدة الفعلية', line: 34, bold: true),
        const Gap(6),
        RowList([
          for (final account in Account.values)
            RowData(
              account.label,
              value: signed(
                shop.balance(account),
                plus: false,
                as: account.text,
              ),
            ),
        ]),
        const Gap(8),
        ChoiceGroup([
          Choice('إيداع', to: '/cash/deposit'),
          Choice('سحب', to: '/cash/withdraw'),
        ]),
        const Gap(12),
        AppButton.card('تحويل بين العملات', to: '/cash/convert'),
        const Gap(12),
        SectionTitle('إدارة الصندوق', line: 34, bold: true),
        const Gap(6),
        RowList([
          RowData(
            'سجل الحركات',
            subtitle: 'المقبوضات والمدفوعات',
            to: '/cash/movements',
          ),
          RowData(
            'الأرصدة الافتتاحية',
            subtitle: 'أرصدة كل عملة ووسيلة',
            to: '/cash/opening',
          ),
          RowData(
            'جرد الصندوق',
            subtitle: 'مطابقة الرصيد الفعلي',
            to: '/inventory/cash',
          ),
        ], height: 66),
      ],
    );
  }
}
