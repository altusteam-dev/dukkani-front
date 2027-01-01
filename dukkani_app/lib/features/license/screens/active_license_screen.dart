import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../shop/data/shop_store.dart';

/// الترخيص والتفعيل (10.12).
class ActiveLicenseScreen extends StatelessWidget {
  const ActiveLicenseScreen({super.key});

  @override
  Widget build(BuildContext context) => AppPage(
    title: 'الترخيص والتفعيل',
    children: [
      SummaryCard(
        const SummaryData(
          'حالة الترخيص',
          'مفعّل',
          'ترخيص دائم · شراء لمرة واحدة',
        ),
        icon: AppIcons.settings,
        tone: Tone.positive,
      ),
      const Gap(12),
      RowList([
        RowData('المحل', value: shopStore.value.name),
        const RowData('رقم الترخيص', value: 'DK-001'),
        const RowData('حالة التحقق', value: 'صالح'),
        const RowData('الجهاز', value: 'مرتبط'),
        const RowData('نقل الترخيص إلى جهاز آخر', to: '/license/transfer'),
      ]),
    ],
  );
}
