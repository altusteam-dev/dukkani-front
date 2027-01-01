import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../core/app_version.dart';

/// تحديث التطبيق (10.16).
class AppUpdateScreen extends StatelessWidget {
  const AppUpdateScreen({super.key});

  @override
  Widget build(BuildContext context) => AppPage(
    title: 'تحديث التطبيق',
    children: [
      SummaryCard(
        const SummaryData('الإصدار المثبت', appVersion, 'Dukkani for Android'),
        icon: AppIcons.settings,
      ),
      const Gap(12),
      const RowList([
        RowData('طريقة التحديث', value: 'يدوي'),
        RowData('مصدر التحديث', value: 'فريق دكاني'),
      ]),
      const Gap(8),
      InfoNote(
        'تواصل مع الفريق للحصول على ملف تحديث رسمي. تؤخذ نسخة آمنة قبل ترحيل البيانات عند الحاجة.',
        minHeight: 86,
      ),
      const Gap(12),
      AppButton.card('النسخ الاحتياطي', to: '/backup'),
      const Gap(12),
      AppButton.card('التواصل مع الدعم', to: '/settings/support'),
    ],
  );
}
