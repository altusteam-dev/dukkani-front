import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';
import 'active_license_screen.dart';

/// الترخيص والتفعيل (10.10).
class LicenseScreen extends StatelessWidget {
  const LicenseScreen({super.key});

  @override
  Widget build(BuildContext context) =>
      context.shop.licensed.value ? const ActiveLicenseScreen() : _trial();

  Widget _trial() => AppPage(
    title: 'الترخيص والتفعيل',
    action: AppButton('تفعيل التطبيق', to: '/license/request'),
    children: [
      SummaryCard(
        const SummaryData(
          'الفترة التجريبية',
          '4 أيام متبقية',
          'مدة التجربة الكلية: 7 أيام',
        ),
        icon: AppIcons.settings,
      ),
      const Gap(12),
      RowList(const [
        RowData('نوع الترخيص', value: 'تجريبي'),
        RowData('مدة الترخيص الدائم', value: 'دائم'),
        RowData('طريقة الشراء', value: 'مرة واحدة'),
      ]),
      const Gap(8),
      InfoNote(
        'بعد انتهاء التجربة تبقى قراءة البيانات والتقارير والتصدير والنسخ الاحتياطي متاحة.',
        minHeight: 86,
      ),
      const Gap(12),
      RowList([RowData('طريقة التفعيل', to: '/license/request')]),
    ],
  );
}
