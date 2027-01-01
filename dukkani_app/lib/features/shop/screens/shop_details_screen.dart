import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../data/shop_store.dart';
import '../models/shop_data.dart';

/// بيانات المحل (09.04).
class ShopDetailsScreen extends StatelessWidget {
  const ShopDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
    valueListenable: shopStore,
    builder: (context, shop, _) => _page(shop),
  );

  Widget _page(ShopData shop) => AppPage(
    title: 'بيانات المحل',
    action: AppButton('تعديل البيانات', to: '/shop/edit'),
    children: [
      SummaryCard(
        SummaryData('بيانات المحل', shop.name, 'محل دكاني'),
        icon: AppIcons.settings,
      ),
      const Gap(12),
      RowList([
        RowData('اسم المالك', value: shop.owner.isEmpty ? '—' : shop.owner),
        RowData('رقم الهاتف', value: shop.phone.isEmpty ? '—' : shop.phone),
        RowData('العنوان', value: shop.address.isEmpty ? '—' : shop.address),
        const RowData('عملة الحساب', value: 'ليرة سورية'),
      ]),
      const Gap(8),
      SectionTitle('الفواتير', line: 34, bold: true),
      const Gap(6),
      RowList([
        RowData(
          'تخصيص الفاتورة',
          subtitle: 'بيانات الطباعة والعبارة الختامية',
          to: '/shop/invoice-design',
        ),
      ], height: 66),
      const Gap(8),
      InfoNote(
        'تعديل بيانات المحل لا يغير بيانات الفواتير السابقة.',
        minHeight: 64,
      ),
    ],
  );
}
